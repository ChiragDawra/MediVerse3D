"""Builds the detailed, illustrative organ assets for the 3D viewer.

Run headless (Blender 4.2+; built with 5.3):
    /Applications/Blender.app/Contents/MacOS/Blender -b --factory-startup \
        -P tool/blender/build_organs.py -- [OUT_DIR]

Input : web/anatomy/assets/astronaut_digital_twin.glb (3DBlend body, via tool/sync_anatomy_assets.sh)
Output: OUT_DIR (default web/anatomy/organs/)
  liver_detail.glb                 refined liver + gallbladder (body world space), neutral textures embedded
  liver_{steatosis,nodular}_*.jpg  texture swaps for the illustrative liver states (shape never changes)
  heart_detail.glb                 heart chambers with baked myocardium + epicardial-fat atlas,
                                   coronary arteries carrying _LAD/_RCA/_LCX masks, cardiac veins;
                                   the body's Heart_Contract morph is preserved
Everything is procedural (Cycles bake), synthetic and illustrative: no patient data, and finding
severity never changes geometry (PRD 6.1: no "corrosion", no fat-% inference).
"""
import math
import os
import sys

import bmesh
import bpy
import mathutils
from mathutils.bvhtree import BVHTree
from mathutils.kdtree import KDTree

HERE = os.path.dirname(os.path.abspath(__file__))
APP = os.path.normpath(os.path.join(HERE, "..", ".."))
SRC = os.path.join(APP, "web", "anatomy", "assets", "astronaut_digital_twin.glb")
argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
OUT = argv[0] if argv else os.path.join(APP, "web", "anatomy", "organs")
os.makedirs(OUT, exist_ok=True)
FALCIFORM_X = 0.0  # body midline; the viewer splits liver lobes at the same x


# ---------------------------------------------------------------- helpers
def L(r, g, b):
    """sRGB 0-255 -> linear RGBA."""
    c = lambda x: (x / 255) / 12.92 if x / 255 <= 0.04045 else ((x / 255 + 0.055) / 1.055) ** 2.4
    return (c(r), c(g), c(b), 1.0)


class Nodes:
    def __init__(self, name):
        m = bpy.data.materials.get(name) or bpy.data.materials.new(name)
        m.use_nodes = True
        m.node_tree.nodes.clear()
        self.mat, self.nt = m, m.node_tree
        out = self.new("ShaderNodeOutputMaterial")
        self.bsdf = self.new("ShaderNodeBsdfPrincipled")
        self.link(self.bsdf.outputs[0], out.inputs[0])
        self.co = self.new("ShaderNodeTexCoord").outputs["Object"]

    def new(self, kind):
        return self.nt.nodes.new(kind)

    def link(self, a, b):
        self.nt.links.new(a, b)

    def noise(self, vec, scale, detail=6.0, rough=0.55):
        n = self.new("ShaderNodeTexNoise")
        n.inputs["Scale"].default_value, n.inputs["Detail"].default_value, n.inputs["Roughness"].default_value = scale, detail, rough
        self.link(vec, n.inputs["Vector"])
        return n

    def voronoi(self, vec, scale, feature="F1", rand=1.0):
        n = self.new("ShaderNodeTexVoronoi")
        n.feature = feature
        n.inputs["Scale"].default_value, n.inputs["Randomness"].default_value = scale, rand
        self.link(vec, n.inputs["Vector"])
        return n

    def ramp(self, src, stops):
        r = self.new("ShaderNodeValToRGB")
        els = r.color_ramp.elements
        while len(els) < len(stops):
            els.new(0.5)
        for e, (pos, col) in zip(els, stops):
            e.position, e.color = pos, col
        self.link(src, r.inputs[0])
        return r.outputs[0]

    def mix(self, fac, a, b, dtype="RGBA"):
        m = self.new("ShaderNodeMix")
        m.data_type = dtype
        ins, out = {"RGBA": ((6, 7), 2), "VECTOR": ((4, 5), 1), "FLOAT": ((2, 3), 0)}[dtype]
        self.link(fac, m.inputs[0])
        for i, v in zip(ins, (a, b)):
            if isinstance(v, (tuple, float)):
                m.inputs[i].default_value = v
            else:
                self.link(v, m.inputs[i])
        return m.outputs[out]

    def math(self, op, a, b=None, c=None, clamp=False):
        m = self.new("ShaderNodeMath")
        m.operation, m.use_clamp = op, clamp
        for i, v in enumerate((a, b, c)):
            if v is None:
                continue
            if isinstance(v, (int, float)):
                m.inputs[i].default_value = v
            else:
                self.link(v, m.inputs[i])
        return m.outputs[0]

    def bump(self, height, strength, distance, normal=None):
        b = self.new("ShaderNodeBump")
        b.inputs["Strength"].default_value, b.inputs["Distance"].default_value = strength, distance
        self.link(height, b.inputs["Height"])
        if normal is not None:
            self.link(normal, b.inputs["Normal"])
        return b.outputs[0]

    def warp(self, scale, amount):
        n = self.noise(self.co, scale, 3.0, 0.5)
        sub = self.new("ShaderNodeVectorMath"); sub.operation = "SUBTRACT"
        self.link(n.outputs["Color"], sub.inputs[0]); sub.inputs[1].default_value = (0.5, 0.5, 0.5)
        sc = self.new("ShaderNodeVectorMath"); sc.operation = "SCALE"
        self.link(sub.outputs[0], sc.inputs[0]); sc.inputs["Scale"].default_value = amount
        add = self.new("ShaderNodeVectorMath"); add.operation = "ADD"
        self.link(self.co, add.inputs[0]); self.link(sc.outputs[0], add.inputs[1])
        return add.outputs[0]

    def ligament(self, col, tint, amount, width=0.0012):
        sep = self.new("ShaderNodeSeparateXYZ"); self.link(self.co, sep.inputs[0])
        d = self.math("DIVIDE", self.math("SUBTRACT", sep.outputs[0], FALCIFORM_X), width)
        g = self.math("EXPONENT", self.math("MULTIPLY", self.math("MULTIPLY", d, d), -1.0))
        return self.mix(self.math("MULTIPLY", g, amount), col, tint)


def world_copy(src_name, new_name, collection, shape_keys=False):
    src = bpy.data.objects[src_name]
    me = src.data.copy()
    me.name = new_name + "_mesh"
    me.transform(src.matrix_world, shape_keys=shape_keys)
    ob = bpy.data.objects.new(new_name, me)
    collection.objects.link(ob)
    for p in me.polygons:
        p.use_smooth = True
    return ob


def apply_subsurf(ob, levels):
    mod = ob.modifiers.new("Subsurf", "SUBSURF")
    mod.levels = mod.render_levels = levels
    dg = bpy.context.evaluated_depsgraph_get()
    me = bpy.data.meshes.new_from_object(ob.evaluated_get(dg))
    ob.modifiers.clear()
    ob.data = me
    for p in me.polygons:
        p.use_smooth = True


def smart_uv(objects, margin):
    for o in bpy.context.view_layer.objects:
        o.select_set(False)
    for o in objects:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objects[0]
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=margin, scale_to_bounds=True)
    bpy.ops.object.mode_set(mode="OBJECT")


def bake_set(objects, material, prefix, sizes=(2048, 1024, 2048)):
    """Bakes base colour / roughness / tangent normal of `material` on `objects` into one atlas."""
    for o in objects:
        o.data.materials.clear()
        o.data.materials.append(material)
    for o in bpy.context.view_layer.objects:
        o.select_set(False)
    for o in objects:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objects[0]
    nt = material.node_tree
    paths = {}
    for kind, size, cs, btype in (("basecolor", sizes[0], "sRGB", "DIFFUSE"), ("roughness", sizes[1], "Non-Color", "ROUGHNESS"), ("normal", sizes[2], "Non-Color", "NORMAL")):
        img = bpy.data.images.new(f"{prefix}_{kind}", size, size, alpha=False)
        img.colorspace_settings.name = cs
        tex = nt.nodes.new("ShaderNodeTexImage"); tex.image = img
        for n in nt.nodes:
            n.select = False
        tex.select = True; nt.nodes.active = tex
        if btype == "DIFFUSE":
            bpy.ops.object.bake(type="DIFFUSE", pass_filter={"COLOR"}, margin=16)
        elif btype == "NORMAL":
            bpy.ops.object.bake(type="NORMAL", normal_space="TANGENT", margin=16)
        else:
            bpy.ops.object.bake(type="ROUGHNESS", margin=16)
        path = os.path.join(OUT, f"{prefix}_{kind}.jpg")
        img.filepath_raw, img.file_format = path, "JPEG"
        img.save(filepath=path, quality=88)
        nt.nodes.remove(tex)
        paths[kind] = path
    return paths


def textured_material(name, paths, coat=0.3):
    m = Nodes(name)
    tb = m.new("ShaderNodeTexImage"); tb.image = bpy.data.images.load(paths["basecolor"])
    tr = m.new("ShaderNodeTexImage"); tr.image = bpy.data.images.load(paths["roughness"]); tr.image.colorspace_settings.name = "Non-Color"
    tn = m.new("ShaderNodeTexImage"); tn.image = bpy.data.images.load(paths["normal"]); tn.image.colorspace_settings.name = "Non-Color"
    nm = m.new("ShaderNodeNormalMap")
    m.link(tb.outputs["Color"], m.bsdf.inputs["Base Color"])
    m.link(tr.outputs["Color"], m.bsdf.inputs["Roughness"])
    m.link(tn.outputs["Color"], nm.inputs["Color"]); m.link(nm.outputs[0], m.bsdf.inputs["Normal"])
    m.bsdf.inputs["Metallic"].default_value = 0.0
    m.bsdf.inputs["Coat Weight"].default_value = coat
    return m.mat


def flat_material(name, rgb, rough):
    m = Nodes(name)
    m.bsdf.inputs["Base Color"].default_value = rgb
    m.bsdf.inputs["Roughness"].default_value = rough
    m.bsdf.inputs["Metallic"].default_value = 0.0
    return m.mat


def export(objects, filename, **extra):
    scene = bpy.data.scenes.new("MV_Export_" + filename)
    for o in objects:
        scene.collection.objects.link(o)
    window = bpy.context.window
    if window:
        window.scene = scene
    vl = scene.view_layers[0]
    for o in scene.objects:
        o.select_set(True, view_layer=vl)
    kw = dict(filepath=os.path.join(OUT, filename), export_format="GLB", use_selection=True, use_active_scene=True,
              export_yup=True, export_apply=False, export_texcoords=True, export_normals=True, export_tangents=True,
              export_materials="EXPORT", export_image_format="JPEG", export_jpeg_quality=88, export_vertex_color="NONE",
              export_cameras=False, export_lights=False, export_animations=False)
    kw.update(extra)
    override = dict(scene=scene, view_layer=vl)
    if window:
        override["window"] = window
    with bpy.context.temp_override(**override):
        bpy.ops.export_scene.gltf(**kw)
    # Drop the temporary scene: in background mode the first scene by name becomes
    # the context scene, which would hide later objects from the view layer.
    if window:
        window.scene = bpy.data.scenes["Scene"]
    bpy.data.scenes.remove(scene)


# ---------------------------------------------------------------- liver materials
def neutral_parts(m):
    """Healthy-looking capsule: glossy maroon, faint lobular grain. Returns (colour, roughness, normal)."""
    n1 = m.noise(m.co, 11.0, 8.0, 0.55)
    c = m.ramp(n1.outputs["Fac"], [(0.3, L(74, 17, 13)), (0.55, L(98, 25, 19)), (0.75, L(116, 34, 26))])
    v = m.voronoi(m.warp(60.0, 0.0015), 420.0, "DISTANCE_TO_EDGE")
    e = m.ramp(v.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.1, (0, 0, 0, 1))])
    col = m.mix(m.math("MULTIPLY", e, 0.12), c, L(66, 12, 10))
    n2 = m.noise(m.co, 35.0, 4.0, 0.5)
    rough = m.math("MULTIPLY_ADD", n2.outputs["Fac"], 0.1, 0.18)
    nrm = m.bump(v.outputs["Distance"], 0.025, 0.0005, m.bump(n2.outputs["Fac"], 0.06, 0.002))
    return col, rough, nrm


def liver_neutral():
    m = Nodes("MV_Liver_Neutral")
    col, rough, nrm = neutral_parts(m)
    m.link(m.ligament(col, L(150, 52, 44), 0.35), m.bsdf.inputs["Base Color"])
    m.link(rough, m.bsdf.inputs["Roughness"])
    m.link(nrm, m.bsdf.inputs["Normal"])
    return m.mat


def steatosis_parts(m):
    """Illustrative fatty surface: orange-ochre, irregular lumps, yellow fat, red speckles."""
    wco = m.warp(45.0, 0.006)
    big = m.noise(m.co, 7.0, 5.0, 0.6)
    c = m.ramp(big.outputs["Fac"], [(0.3, L(178, 78, 30)), (0.55, L(204, 112, 40)), (0.8, L(218, 140, 52))])
    lump_a = m.voronoi(wco, 110.0, "SMOOTH_F1")
    lump_b = m.voronoi(wco, 260.0, "F1")
    patch = m.noise(m.co, 16.0, 4.0, 0.55)
    pr = m.ramp(patch.outputs["Fac"], [(0.45, (0, 0, 0, 1)), (0.62, (1, 1, 1, 1))])
    top = m.ramp(lump_a.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.6, (0, 0, 0, 1))])
    fat = m.math("MULTIPLY_ADD", top, 0.3, m.math("MULTIPLY", top, pr), clamp=True)
    col = m.mix(fat, c, L(232, 184, 86))
    edge = m.voronoi(wco, 110.0, "DISTANCE_TO_EDGE")
    er = m.ramp(edge.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.12, (0, 0, 0, 1))])
    col = m.mix(m.math("MULTIPLY", er, 0.65), col, L(168, 66, 30))
    spk = m.noise(m.co, 230.0, 2.0, 0.5)
    sr = m.ramp(spk.outputs["Fac"], [(0.62, (0, 0, 0, 1)), (0.68, (1, 1, 1, 1))])
    col = m.mix(m.math("MULTIPLY", sr, 0.85), col, L(158, 40, 24))
    h = m.math("MULTIPLY_ADD", m.math("SUBTRACT", 1.0, lump_b.outputs["Distance"]), 0.35, m.math("SUBTRACT", 1.0, lump_a.outputs["Distance"]))
    nrm = m.bump(h, 0.5, 0.0035, m.bump(big.outputs["Fac"], 0.12, 0.004))
    rough = m.math("MULTIPLY_ADD", patch.outputs["Fac"], 0.18, 0.3)
    return col, rough, nrm


def liver_steatosis_graded(name, threshold):
    """Patchy fatty surface over the neutral capsule where a smooth mask exceeds `threshold`.
    Lower threshold = more extent; used to echo the reported grade (I / II), never a fat %."""
    m = Nodes(name)
    nc, nr, nn = neutral_parts(m)
    sc, sr, sn = steatosis_parts(m)
    mask_n = m.noise(m.warp(20.0, 0.01), 9.0, 5.0, 0.6)
    mask = m.ramp(mask_n.outputs["Fac"], [(threshold - 0.04, (0, 0, 0, 1)), (threshold + 0.04, (1, 1, 1, 1))])
    m.link(m.ligament(m.mix(mask, nc, sc), L(170, 70, 52), 0.3), m.bsdf.inputs["Base Color"])
    m.link(m.mix(mask, nr, sr, "FLOAT"), m.bsdf.inputs["Roughness"])
    m.link(m.mix(mask, nn, sn, "VECTOR"), m.bsdf.inputs["Normal"])
    return m.mat


def liver_steatosis():
    """Diffuse illustrative fatty liver (reported grade III)."""
    m = Nodes("MV_Liver_Steatosis")
    wco = m.warp(45.0, 0.006)
    big = m.noise(m.co, 7.0, 5.0, 0.6)
    c = m.ramp(big.outputs["Fac"], [(0.3, L(178, 78, 30)), (0.55, L(204, 112, 40)), (0.8, L(218, 140, 52))])
    lump_a = m.voronoi(wco, 110.0, "SMOOTH_F1")
    lump_b = m.voronoi(wco, 260.0, "F1")
    patch = m.noise(m.co, 16.0, 4.0, 0.55)
    pr = m.ramp(patch.outputs["Fac"], [(0.45, (0, 0, 0, 1)), (0.62, (1, 1, 1, 1))])
    top = m.ramp(lump_a.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.6, (0, 0, 0, 1))])
    fat = m.math("MULTIPLY_ADD", top, 0.3, m.math("MULTIPLY", top, pr), clamp=True)
    col = m.mix(fat, c, L(232, 184, 86))
    edge = m.voronoi(wco, 110.0, "DISTANCE_TO_EDGE")
    er = m.ramp(edge.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.12, (0, 0, 0, 1))])
    col = m.mix(m.math("MULTIPLY", er, 0.65), col, L(168, 66, 30))
    spk = m.noise(m.co, 230.0, 2.0, 0.5)
    sr = m.ramp(spk.outputs["Fac"], [(0.62, (0, 0, 0, 1)), (0.68, (1, 1, 1, 1))])
    col = m.mix(m.math("MULTIPLY", sr, 0.85), col, L(158, 40, 24))
    m.link(m.ligament(col, L(190, 92, 60), 0.3), m.bsdf.inputs["Base Color"])
    h = m.math("MULTIPLY_ADD", m.math("SUBTRACT", 1.0, lump_b.outputs["Distance"]), 0.35, m.math("SUBTRACT", 1.0, lump_a.outputs["Distance"]))
    m.link(m.bump(h, 0.5, 0.0035, m.bump(big.outputs["Fac"], 0.12, 0.004)), m.bsdf.inputs["Normal"])
    m.link(m.math("MULTIPLY_ADD", patch.outputs["Fac"], 0.18, 0.3), m.bsdf.inputs["Roughness"])
    return m.mat


def liver_nodular():
    """Illustrative nodular contour: irregular rounded nodules, per-nodule tone, dark septa."""
    m = Nodes("MV_Liver_Nodular")
    wco = m.warp(30.0, 0.01)
    cells = m.voronoi(wco, 68.0, "SMOOTH_F1")
    cells.inputs["Smoothness"].default_value = 0.6
    ids = m.voronoi(wco, 68.0, "F1")
    tone = m.ramp(m.math("ADD", ids.outputs["Color"], 0.0), [(0.0, L(112, 64, 36)), (0.5, L(140, 86, 48)), (1.0, L(162, 108, 60))])
    dome = m.ramp(cells.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.75, (0, 0, 0, 1))])
    col = m.mix(m.math("MULTIPLY", dome, 0.25), tone, L(182, 128, 76))
    edge = m.voronoi(wco, 68.0, "DISTANCE_TO_EDGE")
    er = m.ramp(edge.outputs["Distance"], [(0.0, (1, 1, 1, 1)), (0.06, (0, 0, 0, 1))])
    col = m.mix(m.math("MULTIPLY", er, 0.7), col, L(78, 36, 20))
    m.link(m.ligament(col, L(186, 116, 84), 0.3), m.bsdf.inputs["Base Color"])
    h = m.math("POWER", m.math("SUBTRACT", 1.0, cells.outputs["Distance"], clamp=True), 0.7)
    fine = m.noise(m.co, 120.0, 4.0, 0.5)
    m.link(m.bump(h, 0.75, 0.007, m.bump(fine.outputs["Fac"], 0.08, 0.001)), m.bsdf.inputs["Normal"])
    m.bsdf.inputs["Roughness"].default_value = 0.42
    return m.mat


def heart_myocardium():
    """Glossy myocardium with epicardial fat from the per-vertex 'fat' mask."""
    m = Nodes("MV_Heart_Myo")
    n1 = m.noise(m.co, 18.0, 8.0, 0.6)
    r1 = m.ramp(n1.outputs["Fac"], [(0.3, L(112, 22, 22)), (0.7, L(150, 36, 32))])
    wave = m.new("ShaderNodeTexWave"); wave.wave_type = "BANDS"
    wave.inputs["Scale"].default_value, wave.inputs["Distortion"].default_value, wave.inputs["Detail"].default_value = 160.0, 6.0, 3.0
    m.link(m.co, wave.inputs["Vector"])
    myo = m.mix(m.math("MULTIPLY", wave.outputs["Fac"], 0.06), r1, L(90, 16, 16))
    attr = m.new("ShaderNodeAttribute"); attr.attribute_name = "fat"; attr.attribute_type = "GEOMETRY"
    n2 = m.noise(m.co, 55.0, 4.0, 0.6)
    fm = m.math("ADD", attr.outputs["Fac"], m.math("MULTIPLY", m.math("SUBTRACT", n2.outputs["Fac"], 0.5), 0.35))
    fat = m.ramp(fm, [(0.74, (0, 0, 0, 1)), (0.86, (1, 1, 1, 1))])
    lumps = m.voronoi(m.co, 260.0, "SMOOTH_F1")
    fat_col = m.ramp(lumps.outputs["Distance"], [(0.0, L(238, 202, 120)), (0.6, L(214, 168, 80))])
    m.link(m.mix(fat, myo, fat_col), m.bsdf.inputs["Base Color"])
    m.link(m.mix(fat, (0.24, 0.24, 0.24, 1), (0.38, 0.38, 0.38, 1)), m.bsdf.inputs["Roughness"])
    h = m.math("ADD", m.math("MULTIPLY", m.math("SUBTRACT", 1.0, lumps.outputs["Distance"]), fat), m.math("MULTIPLY", wave.outputs["Fac"], 0.07))
    m.link(m.bump(h, 0.35, 0.002), m.bsdf.inputs["Normal"])
    return m.mat


# ---------------------------------------------------------------- build
def setup():
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    try:
        prefs = bpy.context.preferences.addons["cycles"].preferences
        prefs.compute_device_type = "METAL"
        prefs.get_devices()
        for d in prefs.devices:
            d.use = True
        scene.cycles.device = "GPU"
    except Exception:
        scene.cycles.device = "CPU"
    scene.cycles.samples = 8
    scene.render.bake.margin = 16
    bpy.ops.import_scene.gltf(filepath=SRC)
    col = bpy.data.collections.new("MV_Detail")
    scene.collection.children.link(col)
    return col


def build_liver(col):
    liv = world_copy("ORG_Liver", "LIV_Detail", col)
    gb = world_copy("ORG_Gallbladder", "GB_Detail", col)
    apply_subsurf(liv, 2)
    apply_subsurf(gb, 2)
    bm = bmesh.new(); bm.from_mesh(liv.data); bm.normal_update()
    for v in bm.verts:  # falciform groove on the anterior / superior surface (front = -Y)
        n = v.normal
        k = max(0.0, min(1.0, (0.25 - n.y) / 0.5)) * max(0.0, min(1.0, (n.z + 0.2) / 0.45))
        depth = 0.0024 * math.exp(-((v.co.x - FALCIFORM_X) / 0.0042) ** 2) + 0.0022 * math.exp(-((v.co.x - FALCIFORM_X) / 0.0032) ** 2)
        if k > 0:
            v.co -= n * depth * k
    bm.to_mesh(liv.data); bm.free()
    smart_uv([liv], 0.006)
    smart_uv([gb], 0.006)
    neutral = bake_set([liv], liver_neutral(), "liver_neutral")
    bake_set([liv], liver_steatosis(), "liver_steatosis")
    bake_set([liv], liver_steatosis_graded("MV_Liver_Steatosis_g1", 0.58), "liver_steatosis_g1")
    bake_set([liv], liver_steatosis_graded("MV_Liver_Steatosis_g2", 0.47), "liver_steatosis_g2")
    bake_set([liv], liver_nodular(), "liver_nodular")
    liv.data.materials.clear(); liv.data.materials.append(textured_material("MV_Liver_Export", neutral))
    gb.data.materials.clear(); gb.data.materials.append(flat_material("MV_GB_Export", L(88, 122, 46), 0.24))
    export([liv, gb], "liver_detail.glb", export_apply=True)


def build_heart(col):
    chambers = ["ORG_Heart_LeftVentricle", "ORG_Heart_RightVentricle", "ORG_Heart_LeftAtrium", "ORG_Heart_RightAtrium", "ORG_Heart_Septum"]
    vessels = ["VESSEL_CoronaryArteries", "VESSEL_CardiacVeins"]
    obs = {n: world_copy(n, "HD_" + n, col, shape_keys=True) for n in chambers + vessels}

    def tree(names):
        verts, polys, off = [], [], 0
        for n in names:
            me = obs[n].data
            verts += [v.co.copy() for v in me.vertices]
            polys += [[i + off for i in p.vertices] for p in me.polygons]
            off += len(me.vertices)
        return BVHTree.FromPolygons(verts, polys)

    def dist(t, co):
        hit = t.find_nearest(co)
        return (hit[0] - co).length if hit and hit[0] else 1.0

    def sstep(e0, e1, x):
        t = max(0.0, min(1.0, (x - e0) / (e1 - e0)))
        return t * t * (3 - 2 * t)

    vessel_t = tree(vessels)
    atria_t = tree(["ORG_Heart_LeftAtrium", "ORG_Heart_RightAtrium"])
    vent_t = tree(["ORG_Heart_LeftVentricle", "ORG_Heart_RightVentricle"])
    for n in chambers:  # epicardial fat: vessel beds + atrioventricular grooves
        me = obs[n].data
        other = atria_t if ("Ventricle" in n or "Septum" in n) else vent_t
        attr = me.color_attributes.new("fat", "FLOAT_COLOR", "POINT")
        for i, v in enumerate(me.vertices):
            f = max(sstep(0.010, 0.0025, dist(vessel_t, v.co)), 0.85 * sstep(0.014, 0.004, dist(other, v.co)))
            attr.data[i].color = (f, f, f, 1.0)

    lv = obs["ORG_Heart_LeftVentricle"].data
    center = sum((v.co for v in lv.vertices), mathutils.Vector()) / len(lv.vertices)

    def boundary(a, b_tree, maxd):
        return [v.co.copy() for v in obs[a].data.vertices if dist(b_tree, v.co) < maxd]

    def kd(points):
        t = KDTree(max(1, len(points)))
        for i, p in enumerate(points):
            t.insert(p, i)
        t.balance()
        return t

    grooves = {
        "LAD": kd([p for p in boundary("ORG_Heart_LeftVentricle", tree(["ORG_Heart_RightVentricle"]), 0.004) if p.y < center.y]),
        "RCA": kd(boundary("ORG_Heart_RightVentricle", tree(["ORG_Heart_RightAtrium"]), 0.004)),
        "LCX": kd(boundary("ORG_Heart_LeftVentricle", tree(["ORG_Heart_LeftAtrium"]), 0.004)),
    }
    cor = obs["VESSEL_CoronaryArteries"].data
    for k in grooves:
        cor.attributes.new("_" + k, "FLOAT", "POINT")
    for i, v in enumerate(cor.vertices):  # nearest groove within 10 mm names the branch
        best, bd = None, 0.010
        for k, t in grooves.items():
            co, _, d = t.find(v.co)
            if co is not None and d < bd:
                best, bd = k, d
        for k in grooves:
            cor.attributes["_" + k].data[i].value = 1.0 if k == best else 0.0

    chamber_obs = [obs[n] for n in chambers]
    smart_uv(chamber_obs, 0.004)
    paths = bake_set(chamber_obs, heart_myocardium(), "heart_myocardium")
    export_mat = textured_material("MV_Heart_Export", paths, coat=0.35)
    for o in chamber_obs:
        o.data.materials.clear(); o.data.materials.append(export_mat)
    obs["VESSEL_CoronaryArteries"].data.materials.clear()
    obs["VESSEL_CoronaryArteries"].data.materials.append(flat_material("MV_Coronary_Export", L(196, 34, 30), 0.28))
    obs["VESSEL_CardiacVeins"].data.materials.clear()
    obs["VESSEL_CardiacVeins"].data.materials.append(flat_material("MV_CardiacVein_Export", L(70, 52, 118), 0.3))
    extras = build_heart_view(col, obs["VESSEL_CoronaryArteries"])
    export(list(obs.values()) + extras, "heart_detail.glb", export_morph=True, export_morph_normal=True, export_attributes=True)


def build_heart_view(col, coronary):
    """Heart-mode extras (HV_*): great vessels trimmed to short stumps around the heart, and an
    illustrative plaque collar at the proximal-mid LAD shown only for a reported LAD narrowing."""
    centre, radius = mathutils.Vector((0.0207, -0.0314, 1.3206)), 0.072
    art = flat_material("MV_GreatArtery_Export", L(168, 30, 28), 0.3)
    ven = flat_material("MV_GreatVein_Export", L(72, 92, 168), 0.3)
    pvn = flat_material("MV_PulmVein_Export", L(186, 52, 46), 0.3)
    out = []
    for src, mat in (("VESSEL_PulmonaryArtery_L", ven), ("VESSEL_PulmonaryArtery_R", ven), ("VESSEL_PulmonaryVeins_L", pvn),
                     ("VESSEL_PulmonaryVeins_R", pvn), ("VESSEL_PulmonaryTrunk", ven), ("VESSEL_Aorta_Ascending", art),
                     ("VESSEL_Aorta_Arch", art), ("VESSEL_VenaCava_Superior", ven)):
        ob = world_copy(src, "HV_" + src, col)
        if "Pulmonary" in src and "Trunk" not in src:
            bm = bmesh.new(); bm.from_mesh(ob.data)
            bmesh.ops.delete(bm, geom=[f for f in bm.faces if any((v.co - centre).length > radius for v in f.verts)], context="FACES")
            bmesh.ops.delete(bm, geom=[v for v in bm.verts if not v.link_faces], context="VERTS")
            edges = [e for e in bm.edges if e.is_boundary]
            if edges:
                bmesh.ops.holes_fill(bm, edges=edges, sides=0)
            bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
            bm.to_mesh(ob.data); bm.free()
        apply_subsurf(ob, 1 if len(ob.data.vertices) > 600 else 2)
        if "Pulmonary" in src and "Trunk" not in src:  # drop clipping crumbs
            bm = bmesh.new(); bm.from_mesh(ob.data); seen, kill = set(), []
            for v in bm.verts:
                if v in seen:
                    continue
                comp, stack = [], [v]; seen.add(v)
                while stack:
                    x = stack.pop(); comp.append(x)
                    for e in x.link_edges:
                        y = e.other_vert(x)
                        if y not in seen:
                            seen.add(y); stack.append(y)
                if len(comp) < 250:
                    kill += comp
            bmesh.ops.delete(bm, geom=kill, context="VERTS"); bm.to_mesh(ob.data); bm.free()
        ob.data.materials.clear(); ob.data.materials.append(mat)
        out.append(ob)

    # LAD plaque: centre of the vessel ring at 58-72 % of the LAD's height, axis by power iteration.
    me = coronary.data
    lad = [i for i, a in enumerate(me.attributes["_LAD"].data) if a.value > 0.5]
    zs = sorted(me.vertices[i].co.z for i in lad)
    zlo, zhi = zs[0], zs[-1]
    slab = [i for i in lad if zlo + 0.58 * (zhi - zlo) <= me.vertices[i].co.z <= zlo + 0.72 * (zhi - zlo)]
    mean = sum((me.vertices[i].co for i in slab), mathutils.Vector()) / len(slab)
    seed = min(slab, key=lambda i: (me.vertices[i].co - mean).length)
    ring = [i for i in lad if (me.vertices[i].co - me.vertices[seed].co).length < 0.0035]
    c = sum((me.vertices[i].co for i in ring), mathutils.Vector()) / len(ring)
    cov = mathutils.Matrix(((0, 0, 0), (0, 0, 0), (0, 0, 0)))
    for i in lad:
        d = me.vertices[i].co - c
        if d.length < 0.009:
            for a in range(3):
                for b in range(3):
                    cov[a][b] += d[a] * d[b]
    axis = mathutils.Vector((0, 0, 1))
    for _ in range(30):
        axis = (cov @ axis).normalized()
    rad = sum(((me.vertices[i].co - c) - axis * (me.vertices[i].co - c).dot(axis)).length for i in ring) / len(ring)
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=28, v_segments=18, radius=1.0)
    for v in bm.verts:  # lumpy collar, longer along the vessel; viewer enlarges it 1.6x around its centre
        x, y, z = v.co
        bump = 1.0 + 0.12 * math.sin(5 * math.atan2(y, x)) * math.cos(3 * z)
        v.co = mathutils.Vector((x * rad * 2.6 * bump, y * rad * 2.6 * bump, z * rad * 3.9))
    bm.transform(mathutils.Matrix.Translation(c) @ axis.to_track_quat("Z", "Y").to_matrix().to_4x4())
    lm = bpy.data.meshes.new("HV_LAD_Lesion_mesh"); bm.to_mesh(lm); bm.free()
    for p in lm.polygons:
        p.use_smooth = True
    lesion = bpy.data.objects.new("HV_LAD_Lesion", lm); col.objects.link(lesion)
    lesion.data.materials.append(flat_material("MV_Plaque_Export", (0.86, 0.78, 0.56, 1.0), 0.4))
    keys = me.shape_keys.key_blocks  # follow the conceptual pumping like the nearby coronary surface
    near = [i for i in range(len(me.vertices)) if (me.vertices[i].co - c).length < 0.006]
    delta = sum((keys["Heart_Contract"].data[i].co - keys["Basis"].data[i].co for i in near), mathutils.Vector()) / max(1, len(near))
    lesion.shape_key_add(name="Basis")
    k = lesion.shape_key_add(name="Heart_Contract")
    for i, v in enumerate(lesion.data.vertices):
        k.data[i].co = v.co + delta
    return out + [lesion]


if __name__ == "__main__":
    collection = setup()
    build_liver(collection)
    build_heart(collection)
    print("MediVerse organs written to", OUT)
