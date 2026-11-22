// MediVerse 3D anatomy viewer v2 (scene contract v2, contracts/README.md).
// One persistent viewer: Body / Heart / Liver modes, all reviewed reports as
// layers (current = teal, past = slate fading with age, uncertain = amber).
// Only allowlisted scene IDs, parts and anchors are drawn; labels are text.
// Bridge (same-origin postMessage, JSON strings):
//   in : {type: 'MEDIVERSE_STATE', version: '2.0', state}
//   out: VIEWER_READY | HOTSPOT_SELECTED {findingId} | VIEWER_UNAVAILABLE {reason}
import * as THREE from 'three';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import { MeshSurfaceSampler } from 'three/addons/math/MeshSurfaceSampler.js';
import { MeshoptDecoder } from 'three/addons/libs/meshopt_decoder.module.js';

// One loader for all GLBs; decodes meshopt-compressed models (gltfpack -cc).
const gltfLoader = new GLTFLoader().setMeshoptDecoder(MeshoptDecoder);

const ALLOWED_SCENES = new Set([
  'BODY_OVERVIEW', 'LIVER_NEUTRAL', 'LIVER_STEATOSIS_EDUCATIONAL', 'LIVER_NODULAR_EDUCATIONAL',
  'HEART_NEUTRAL', 'HEART_EF_EDUCATIONAL', 'HEART_LAD_STENOSIS_EDUCATIONAL',
  'CANCER_PRIMARY_SITE_MARKER', 'CANCER_REPORTED_SECONDARY_SITE_MARKER', 'UNSUPPORTED_TEXT_ONLY',
]);
const COLORS = { current: 0x2dd4bf, past: 0x7c8db5, uncertain: 0xf5b041 };
const ORIGIN = window.location.origin;
const post = (msg) => window.parent?.postMessage(JSON.stringify(msg), ORIGIN);
const $ = (id) => document.getElementById(id);

function unavailable(reason, text) {
  $('status').textContent = text;
  $('status').style.display = 'grid';
  post({ type: 'VIEWER_UNAVAILABLE', reason });
}

let renderer;
try {
  renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
} catch (e) {
  unavailable('webgl_unavailable', '3D is not available in this browser. All findings remain readable as text.');
  throw e;
}
const stage = $('stage');
renderer.setPixelRatio(Math.min(devicePixelRatio, 2));
renderer.outputColorSpace = THREE.SRGBColorSpace;
renderer.toneMapping = THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure = 0.95;
stage.appendChild(renderer.domElement);
const scene3 = new THREE.Scene();
scene3.environment = new THREE.PMREMGenerator(renderer).fromScene(new RoomEnvironment(), 0.04).texture;
scene3.environmentIntensity = 0.7; // softer fill keeps organ colours saturated
const camera = new THREE.PerspectiveCamera(30, 1, 0.005, 50);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.minDistance = 0.12;
controls.maxDistance = 6;
scene3.add(new THREE.HemisphereLight(0xdff6ff, 0x1b2630, 0.45));
const key = new THREE.DirectionalLight(0xfff3e6, 2.1); key.position.set(-1.2, 2.2, 2.8); scene3.add(key);
const rim = new THREE.DirectionalLight(0x7fe7ff, 0.8); rim.position.set(1.5, 1.0, -2.5); scene3.add(rim);

function resize() {
  const w = stage.clientWidth || 1, h = stage.clientHeight || 1;
  renderer.setSize(w, h);
  camera.aspect = w / h;
  camera.updateProjectionMatrix();
}
new ResizeObserver(resize).observe(stage);
resize();

let contract, root;
try {
  contract = await fetch('assets/astronaut_visualization_contract.json').then((r) => r.json());
  // Compressed body model (~3 MB) first; original (~15 MB) as fallback.
  const progress = (e) => {
    $('status').textContent = e.total
      ? `Loading anatomy… ${Math.round((e.loaded / e.total) * 100)}%`
      : `Loading anatomy… ${(e.loaded / 1048576).toFixed(1)} MB`;
  };
  let lastError;
  for (const url of ['assets/astronaut_digital_twin.meshopt.glb', 'assets/astronaut_digital_twin.glb']) {
    try {
      root = (await gltfLoader.loadAsync(url, progress)).scene;
      break;
    } catch (e) {
      lastError = e;
    }
  }
  if (!root) throw lastError;
} catch (e) {
  unavailable('asset_missing', 'Anatomy asset not found. Run tool/sync_anatomy_assets.sh, then reload.');
  throw e;
}
scene3.add(root);
$('status').style.display = 'none';
const node = (n) => root.getObjectByName(n);
const meshesUnder = (o) => { const out = []; o?.traverse((m) => { if (m.isMesh) out.push(m); }); return out; };
const worldBox = (objs) => { const b = new THREE.Box3(); objs.filter(Boolean).forEach((o) => b.expandByObject(o)); return b; };
const systemGroups = Object.fromEntries(Object.entries(contract.system_group_nodes).map(([k, n]) => [k, node(n)]));
// gltfpack keeps named nodes but moves their meshes into unnamed children, so
// resolve the skin to its mesh (works for compressed and original models).
const skinNode = node('BODY_Skin');
const skin = skinNode.isMesh ? skinNode : meshesUnder(skinNode)[0];
const skinSolid = skin.material;
const skinGlass = skinSolid.clone();
Object.assign(skinGlass, { transparent: true, opacity: 0.16, depthWrite: false });

// Wet, physically based look for internal organs (keeps original colours).
root.traverse((m) => {
  if (!m.isMesh || m === skin || !m.material?.color) return;
  const src = m.material;
  const phys = new THREE.MeshPhysicalMaterial({
    color: src.color, map: src.map ?? null, roughness: 0.42, metalness: 0,
    clearcoat: 0.35, clearcoatRoughness: 0.35, sheen: 0.12, sheenColor: new THREE.Color(0xffd6d6),
  });
  m.material = phys;
  m.userData.base = phys;
});

// ---------- detailed organs (Blender-baked into web/anatomy/organs/, optional; see tool/blender/) ----------
// liver_detail.glb holds a refined liver + gallbladder in body world space with
// the neutral texture set; other illustrative states are texture swaps only, so
// the organ's shape never changes with a finding.
const LIVER_STATE_TEXTURES = {
  steatosis_g1: 'liver_steatosis_g1', steatosis_g2: 'liver_steatosis_g2', steatosis: 'liver_steatosis', nodular: 'liver_nodular',
};
const liverStates = {}; // state -> material (neutral = mesh.userData.base)
function swapInDetail(gltfScene, detailName, bodyName, coat) {
  const src = gltfScene.getObjectByName(detailName);
  const dst = meshesUnder(node(bodyName))[0];
  if (!src?.isMesh || !dst) return null;
  dst.updateWorldMatrix(true, false);
  const toLocal = new THREE.Matrix4().copy(dst.matrixWorld).invert().multiply(src.matrixWorld);
  const g = src.geometry.clone().applyMatrix4(toLocal);
  // applyMatrix4 skips morph targets; deltas only need the linear part.
  const lin = new THREE.Matrix3().setFromMatrix4(toLocal), nrm = new THREE.Matrix3().getNormalMatrix(toLocal);
  for (const a of g.morphAttributes.position || []) a.applyMatrix3(lin);
  for (const a of g.morphAttributes.normal || []) a.applyNormalMatrix(nrm);
  dst.geometry = g;
  dst.updateMorphTargets();
  // GLTFLoader names morphs on the mesh (extras.targetNames), not on the attributes.
  if (src.morphTargetDictionary) {
    dst.morphTargetDictionary = { ...src.morphTargetDictionary };
    dst.morphTargetInfluences = src.morphTargetInfluences.map(() => 0);
  }
  const s = src.material;
  const mat = new THREE.MeshPhysicalMaterial({
    color: s.color, map: s.map, normalMap: s.normalMap, normalScale: s.normalScale.clone(),
    roughnessMap: s.roughnessMap, roughness: s.roughness, metalness: 0,
    clearcoat: coat, clearcoatRoughness: 0.16,
  });
  dst.material = mat;
  dst.userData.base = mat;
  return dst;
}
let heartView = null, ladLesion = null;
const HEART_PARTS = ['ORG_Heart_LeftVentricle', 'ORG_Heart_RightVentricle', 'ORG_Heart_LeftAtrium', 'ORG_Heart_RightAtrium',
  'ORG_Heart_Septum', 'VESSEL_CoronaryArteries', 'VESSEL_CardiacVeins'];
async function loadDetailedHeart() {
  try {
    const gltf = await gltfLoader.loadAsync('organs/heart_detail.glb');
    gltf.scene.updateMatrixWorld(true);
    for (const n of HEART_PARTS) swapInDetail(gltf.scene, `HD_${n}`, n, n.startsWith('ORG_') ? 0.35 : 0.3);
    // Heart mode shows trimmed great vessels (short stumps) instead of the full lung trees.
    const extras = gltf.scene.children.filter((o) => o.name.startsWith('HV_') && o.isMesh);
    if (extras.length) {
      heartView = new THREE.Group();
      for (const o of extras) {
        const s = o.material;
        o.material = new THREE.MeshPhysicalMaterial({ color: s.color, roughness: s.roughness, metalness: 0, clearcoat: 0.35, clearcoatRoughness: 0.18 });
        o.userData.base = o.material;
        if (o.name === 'HV_LAD_Lesion') {
          // Enlarge around its own centre for legibility; morph deltas (pumping) are unaffected.
          o.geometry.computeBoundingBox();
          const c = o.geometry.boundingBox.getCenter(new THREE.Vector3());
          o.geometry.translate(-c.x, -c.y, -c.z).scale(1.6, 1.6, 1.6).translate(c.x, c.y, c.z);
          ladLesion = o;
        } else heartView.add(o);
      }
      heartView.visible = false;
      scene3.add(heartView);
      if (ladLesion) { ladLesion.visible = false; scene3.add(ladLesion); }
    }
    for (const k of Object.keys(branchCache)) delete branchCache[k];
    sampleCache.clear();
    if (current) render(current);
  } catch (e) {
    console.warn('Detailed heart unavailable, using the body model heart.', e);
  }
}
// Coronary branches (LAD / RCA / LCX) are per-vertex masks baked in Blender from
// groove proximity; a branch sub-mesh is used to place finding dots on it.
const branchCache = {};
function coronaryBranch(key) {
  if (key in branchCache) return branchCache[key];
  const cor = meshesUnder(node('VESSEL_CoronaryArteries'))[0];
  const g = cor?.geometry, mask = g?.attributes[`_${key}`];
  if (!mask) return null; // detail asset not loaded (yet)
  const pos = g.attributes.position, nor = g.attributes.normal, idx = g.index;
  const P = [], Nn = [];
  const tris = (idx ? idx.count : pos.count) / 3;
  for (let t = 0; t < tris; t++) {
    const v = [0, 1, 2].map((k) => (idx ? idx.getX(3 * t + k) : 3 * t + k));
    if (v.every((i) => mask.getX(i) > 0.5)) for (const i of v) { P.push(pos.getX(i), pos.getY(i), pos.getZ(i)); Nn.push(nor.getX(i), nor.getY(i), nor.getZ(i)); }
  }
  if (!P.length) return (branchCache[key] = null);
  const sub = new THREE.BufferGeometry();
  sub.setAttribute('position', new THREE.Float32BufferAttribute(P, 3));
  sub.setAttribute('normal', new THREE.Float32BufferAttribute(Nn, 3));
  const mesh = new THREE.Mesh(sub);
  cor.updateWorldMatrix(true, false);
  mesh.matrix.copy(cor.matrixWorld); mesh.matrixAutoUpdate = false;
  return (branchCache[key] = mesh);
}
// Reported-vessel highlight drawn on the coronary mesh itself (vertex colours),
// so it follows the conceptual pumping animation.
function highlightBranch(key, color) {
  const cor = meshesUnder(node('VESSEL_CoronaryArteries'))[0];
  const g = cor?.geometry, mask = g?.attributes[`_${key}`];
  if (!mask) return false;
  const base = cor.userData.base.color, hi = new THREE.Color(color), c = new THREE.Color();
  const col = new Float32Array(mask.count * 3);
  for (let i = 0; i < mask.count; i++) {
    c.copy(base).lerp(hi, mask.getX(i) > 0.5 ? 0.85 : 0);
    col[i * 3] = c.r; col[i * 3 + 1] = c.g; col[i * 3 + 2] = c.b;
  }
  g.setAttribute('color', new THREE.BufferAttribute(col, 3));
  const mat = cor.userData.base.clone();
  Object.assign(mat, { vertexColors: true, color: new THREE.Color(1, 1, 1), emissive: new THREE.Color(color), emissiveIntensity: 0.08 });
  cor.material = mat;
  return true;
}
async function loadDetailedOrgans() {
  loadDetailedHeart();
  try {
    const gltf = await gltfLoader.loadAsync('organs/liver_detail.glb');
    gltf.scene.updateMatrixWorld(true);
    const liver = swapInDetail(gltf.scene, 'LIV_Detail', 'ORG_Liver', 0.45);
    swapInDetail(gltf.scene, 'GB_Detail', 'ORG_Gallbladder', 0.55);
    if (!liver) return;
    const loader = new THREE.TextureLoader();
    const tex = (file, srgb) => loader.loadAsync(`organs/${file}`).then((t) => {
      t.flipY = false; // glTF UV convention, same as the embedded neutral set
      if (srgb) t.colorSpace = THREE.SRGBColorSpace;
      t.anisotropy = renderer.capabilities.getMaxAnisotropy();
      return t;
    });
    await Promise.all(Object.entries(LIVER_STATE_TEXTURES).map(async ([state, prefix]) => {
      try {
        const [map, normalMap, roughnessMap] = await Promise.all([
          tex(`${prefix}_basecolor.jpg`, true), tex(`${prefix}_normal.jpg`, false), tex(`${prefix}_roughness.jpg`, false),
        ]);
        const m = liver.userData.base.clone();
        Object.assign(m, { map, normalMap, roughnessMap, metalnessMap: null, metalness: 0, roughness: 1, clearcoat: 0.3 });
        liverStates[state] = m;
      } catch (e) {
        console.warn(`Liver state "${state}" textures unavailable.`, e);
      }
    }));
    sampleCache.clear();
    if (current) render(current);
  } catch (e) {
    console.warn('Detailed liver unavailable, using the body model liver.', e);
  }
}
const LIVER_SCENES = { LIVER_NEUTRAL: 'neutral', LIVER_STEATOSIS_EDUCATIONAL: 'steatosis', LIVER_NODULAR_EDUCATIONAL: 'nodular' };
const gradeText = (l) => (l?.parameters?.reportedGrade ? `Grade ${l.parameters.reportedGrade} ` : '');
const GRADE_LEVEL = { I: 1, 1: 1, MILD: 1, II: 2, 2: 2, MODERATE: 2, III: 3, 3: 3, SEVERE: 3 };
// Illustrative extent follows the radiologist's reported grade (a descriptor, not a fat measurement).
function liverLook(layer) {
  const state = LIVER_SCENES[layer.sceneId];
  if (state !== 'steatosis') return state;
  const level = GRADE_LEVEL[String(layer.parameters?.reportedGrade ?? '').trim().toUpperCase()] ?? 2;
  return level === 1 ? 'steatosis_g1' : level === 2 ? 'steatosis_g2' : 'steatosis';
}
function liverMaterial(state) {
  const liver = meshesUnder(node('ORG_Liver'))[0];
  return state === 'neutral' ? liver.userData.base : liverStates[state] || liverStates.steatosis || liver.userData.base;
}
// Second liver (earlier report) beside the real one; returns the box framing both.
function drawLiverCompare(earlier, later) {
  const liver = meshesUnder(node('ORG_Liver'))[0], gb = meshesUnder(node('ORG_Gallbladder'))[0];
  const box = worldBox([liver]);
  const dx = -box.getSize(new THREE.Vector3()).x * 1.3;
  const shift = new THREE.Matrix4().makeTranslation(dx, 0, 0);
  for (const m of [liver, gb].filter(Boolean)) {
    m.updateWorldMatrix(true, false);
    const ghost = new THREE.Mesh(m.geometry, m === liver ? liverMaterial(liverLook(earlier)) : m.material);
    ghost.matrixAutoUpdate = false;
    ghost.matrix.copy(m.matrixWorld).premultiply(shift);
    scene3.add(ghost); overlays.push(ghost);
  }
  const top = (b) => b.getCenter(new THREE.Vector3()).setY(b.max.y + 0.015);
  const ghostBox = box.clone().translate(new THREE.Vector3(dx, 0, 0));
  const describe = (l) => `${gradeText(l)}${{ neutral: 'no structural change described', steatosis: 'fatty infiltration', nodular: 'nodular contour' }[LIVER_SCENES[l.sceneId]]}`;
  addLabel(`Earlier report · ${describe(earlier)}`, top(ghostBox), 'past');
  addLabel(`Latest report · ${describe(later)}`, top(box), '');
  return box.clone().union(ghostBox);
}
function applyLiverState(state) {
  const mat = liverStates[state];
  if (!mat) { if (state.startsWith('steatosis')) mottle('ORG_Liver'); return; }
  for (const m of meshesUnder(node('ORG_Liver'))) m.material = mat;
}

const PART_NAMES = {
  ORG_Liver: 'Liver', ORG_Gallbladder: 'Gallbladder', VESSEL_PortalVein: 'Portal vein', VESSEL_HepaticVeins: 'Hepatic veins',
  VESSEL_VenaCava_Inferior: 'Inferior vena cava', VESSEL_VenaCava_Superior: 'Superior vena cava',
  ORG_Heart_LeftVentricle: 'Left ventricle', ORG_Heart_RightVentricle: 'Right ventricle', ORG_Heart_LeftAtrium: 'Left atrium',
  ORG_Heart_RightAtrium: 'Right atrium', ORG_Heart_Septum: 'Septum', ORG_Heart_Valves: 'Heart valves',
  VESSEL_CoronaryArteries: 'Coronary arteries', VESSEL_CardiacVeins: 'Cardiac veins', VESSEL_Aorta_Ascending: 'Ascending aorta',
  VESSEL_Aorta_Arch: 'Aortic arch', VESSEL_PulmonaryTrunk: 'Pulmonary trunk', VESSEL_PulmonaryArtery_L: 'Left pulmonary artery',
  VESSEL_PulmonaryArtery_R: 'Right pulmonary artery', VESSEL_PulmonaryVeins_L: 'Left pulmonary veins', VESSEL_PulmonaryVeins_R: 'Right pulmonary veins',
};
const DETAIL = {
  heart: ['ORG_Heart', 'VESSEL_CoronaryArteries', 'VESSEL_CardiacVeins', 'VESSEL_Aorta_Ascending', 'VESSEL_Aorta_Arch',
    'VESSEL_PulmonaryTrunk', 'VESSEL_PulmonaryArtery_L', 'VESSEL_PulmonaryArtery_R', 'VESSEL_PulmonaryVeins_L',
    'VESSEL_PulmonaryVeins_R', 'VESSEL_VenaCava_Superior'],
  liver: ['ORG_Liver', 'ORG_Gallbladder', 'VESSEL_PortalVein', 'VESSEL_HepaticVeins', 'VESSEL_VenaCava_Inferior'],
};
const FOCUS = { heart: ['ORG_Heart'], liver: ['ORG_Liver', 'ORG_Gallbladder'] };
const detailNodes = (mode) => (mode === 'heart' && heartView ? ['ORG_Heart', 'VESSEL_CoronaryArteries', 'VESSEL_CardiacVeins'] : DETAIL[mode]);
const FRAME_FACTOR = { heart: 1.6, liver: 1.7 }; // heart view: chambers + trimmed great vessels
const partLabel = (m) => {
  if (m.name === 'HV_LAD_Lesion') return 'Illustrative plaque (reported LAD narrowing)';
  for (let o = m; o; o = o.parent) { const n = PART_NAMES[o.name] || PART_NAMES[o.name.replace(/^HV_/, '')]; if (n) return n; }
  return null;
};

// ---------- camera ----------
const defaultView = { target: new THREE.Vector3(0, 0.95, 0), pos: new THREE.Vector3(0.9, 1.2, 3.6) };
let anim = null;
const flyTo = (target, pos) => { anim = { t0: performance.now(), fromT: controls.target.clone(), fromP: camera.position.clone(), target, pos }; };
function frame(objs, factor = 1.7) { frameBox(worldBox(objs), factor); }
function frameBox(box, factor) {
  if (box.isEmpty()) return flyTo(defaultView.target.clone(), defaultView.pos.clone());
  const c = box.getCenter(new THREE.Vector3());
  const d = Math.max(box.getSize(new THREE.Vector3()).length() * factor, 0.3);
  flyTo(c, c.clone().add(new THREE.Vector3(0.22 * d, 0.12 * d, d)));
}

// ---------- visibility ----------
function showOnly(names) {
  Object.values(systemGroups).forEach((g) => { if (g) g.visible = false; });
  const keep = new Set();
  for (const n of names) {
    const t = node(n);
    if (!t) continue;
    for (let o = t; o && o !== root; o = o.parent) keep.add(o);
    t.traverse((c) => keep.add(c));
  }
  root.traverse((o) => { if (o !== root && !keep.has(o) && o.parent && keep.has(o.parent) && !names.some((n) => o.name === n)) o.visible = false; });
  for (const o of keep) { if (o.userData.default_visible !== false) o.visible = true; }
}
// Organs kept visible inside the see-through body even when their system is off.
const BODY_REVEAL = ['ORG_Heart', 'VESSEL_CoronaryArteries', 'ORG_Liver', 'ORG_Gallbladder'];
const ANCHOR_ORGANS = {
  left_lung: 'ORG_Lung_L', right_lung: 'ORG_Lung_R', liver: 'ORG_Liver', colon_abdomen: 'ORG_LargeIntestine',
  brain_head: 'ORG_Brain', prostate_pelvis: 'ORG_Bladder',
};
function bodyVisibility(filters, reveal) {
  root.traverse((o) => { if (o !== root) o.visible = o.userData.default_visible !== false; });
  for (const [k, g] of Object.entries(systemGroups)) {
    if (g) g.visible = k === 'external' ? true : Boolean(filters.systems?.[k]);
  }
  skin.visible = filters.systems?.external !== false;
  skin.material = filters.xray ? skinGlass : skinSolid;
  if (filters.xray) revealNodes(reveal);
}
// Shows the named nodes inside hidden system groups without showing their siblings.
function revealNodes(names) {
  const targets = names.map(node).filter(Boolean);
  const keep = new Set();
  for (const t of targets) for (let o = t; o && o !== root; o = o.parent) keep.add(o);
  const hidden = new Set([...keep].filter((o) => !o.visible));
  for (const t of targets) {
    const path = [];
    for (let o = t; o && o !== root; o = o.parent) path.unshift(o);
    let forced = false; // below a hidden ancestor: show only the path to the target
    for (const o of path) {
      if (hidden.has(o)) { o.visible = true; forced = true; }
      if (forced && o !== t) for (const c of o.children) if (!keep.has(c)) c.visible = false;
    }
  }
}

// ---------- parts → surface regions (approximate where not modeled) ----------
function partTarget(part) {
  const coronary = node('VESSEL_CoronaryArteries');
  const region = (meshes, test, label) => ({ meshes, test, label });
  switch (part) {
    case 'liver': return region(meshesUnder(node('ORG_Liver')), null, 'Liver');
    case 'LIV_RightLobe': case 'LIV_LeftLobe': {
      // Split at the falciform groove (body midline, x = 0); subject's right = -X.
      const right = part === 'LIV_RightLobe';
      return region(meshesUnder(node('ORG_Liver')), (p) => (right ? p.x < 0 : p.x >= 0), right ? 'Right lobe' : 'Left lobe');
    }
    case 'GALLBLADDER': return region(meshesUnder(node('ORG_Gallbladder')), null, 'Gallbladder');
    case 'heart': return region(meshesUnder(node('ORG_Heart')), null, 'Heart');
    case 'HRT_LV': return region(meshesUnder(node('ORG_Heart_LeftVentricle')), null, 'Left ventricle');
    case 'HRT_RV': return region(meshesUnder(node('ORG_Heart_RightVentricle')), null, 'Right ventricle');
    case 'HRT_LA': return region(meshesUnder(node('ORG_Heart_LeftAtrium')), null, 'Left atrium');
    case 'HRT_RA': return region(meshesUnder(node('ORG_Heart_RightAtrium')), null, 'Right atrium');
    case 'HRT_Septum': return region(meshesUnder(node('ORG_Heart_Septum')), null, 'Septum');
    case 'COR_LAD': case 'COR_RCA': case 'COR_LCX': {
      const branch = coronaryBranch(part.slice(4).toLowerCase());
      if (branch) return region([branch], null, part.slice(4));
      const b = worldBox([node('ORG_Heart')]); const c = b.getCenter(new THREE.Vector3());
      const tests = {
        COR_LAD: (p) => p.z > c.z && p.x > c.x - 0.005, // anterior, toward subject's left
        COR_RCA: (p) => p.x < c.x - 0.005,               // subject's right side
        COR_LCX: (p) => p.z < c.z && p.x > c.x,          // posterior-left
      };
      return region(meshesUnder(coronary), tests[part], `${part.slice(4)} region (approx.; vessel not modeled separately)`);
    }
  }
  return null;
}

function anchorPosition(anchor) {
  const center = (n) => { const o = node(n); return o ? worldBox([o]).getCenter(new THREE.Vector3()) : null; };
  switch (anchor) {
    case 'left_lung': return center('ORG_Lung_L');
    case 'right_lung': return center('ORG_Lung_R');
    case 'liver': return center('ORG_Liver');
    case 'colon_abdomen': return center('ORG_LargeIntestine');
    case 'brain_head': return center('ORG_Brain');
    case 'prostate_pelvis': return center('ORG_Bladder');
    case 'left_breast': case 'right_breast': {
      const lobe = center(anchor === 'left_breast' ? 'ORG_Lung_L_SuperiorLobe' : 'ORG_Lung_R_SuperiorLobe');
      if (!lobe) return null;
      const hit = new THREE.Raycaster(new THREE.Vector3(lobe.x, lobe.y - 0.04, 5), new THREE.Vector3(0, 0, -1)).intersectObject(skin, false)[0];
      return hit ? hit.point : lobe;
    }
  }
  return null;
}

// Deterministic PRNG per finding so dots don't jump between renders.
function rng(seed) { let s = seed >>> 0 || 1; return () => ((s = (s * 1664525 + 1013904223) >>> 0) / 4294967296); }
const sampleCache = new Map();
function samplePoints(target, seed, n) {
  const key = `${seed}|${target.label}|${n}`;
  if (sampleCache.has(key)) return sampleCache.get(key);
  const pts = [];
  const meshes = target.meshes.filter((m) => m.geometry?.attributes?.position);
  if (!meshes.length) return pts;
  const samplers = meshes.map((m) => { const s = new MeshSurfaceSampler(m).setRandomGenerator(rng(seed + m.id)).build(); m.updateWorldMatrix(true, false); return [m, s]; });
  const p = new THREE.Vector3(), nrm = new THREE.Vector3(), r = rng(seed * 7 + 3);
  for (let tries = 0; pts.length < n && tries < n * 30; tries++) {
    const [m, s] = samplers[Math.floor(r() * samplers.length)];
    s.sample(p, nrm);
    p.applyMatrix4(m.matrixWorld);
    if (target.test && !target.test(p)) continue;
    nrm.transformDirection(m.matrixWorld);
    pts.push(p.clone().addScaledVector(nrm, 0.0018));
  }
  sampleCache.set(key, pts);
  return pts;
}

// ---------- state rendering ----------
let overlays = [], labels = [], hotspots = [], pumping = false, current = null, pulseMats = [];
const dot = new THREE.SphereGeometry(1, 10, 10);
function clearOverlays() {
  overlays.forEach((o) => scene3.remove(o));
  overlays = []; hotspots = []; pulseMats = [];
  labels.forEach((l) => l.el.remove()); labels = [];
  root.traverse((m) => { if (m.isMesh && m.userData.base) m.material = m.userData.base; });
  $('xsection').style.display = 'none';
  pumping = false;
  setMorph('heart', 'Heart_Contract', 0);
}
function setMorph(group, target, v) {
  const meshes = contract.morph_targets[group]?.nodes.flatMap((n) => meshesUnder(node(n))) ?? [];
  if (group === 'heart' && ladLesion) meshes.push(ladLesion);
  for (const m of meshes) {
    const i = m.morphTargetDictionary?.[target]; if (i !== undefined) m.morphTargetInfluences[i] = v;
  }
}
function colorFor(layer, marker) {
  if (['suspected', 'indeterminate'].includes(marker.diagnosticStatus)) return COLORS.uncertain;
  return layer.role === 'current' ? COLORS.current : COLORS.past;
}
function addLabel(text, pos, cls) {
  const el = document.createElement('div');
  el.className = `marker ${cls}`;
  el.textContent = text;
  document.body.appendChild(el);
  labels.push({ el, pos: pos.clone() });
}
// Illustrative pale mottling (imaging-reported steatosis only; never scaled by
// grade): soft blotches baked into vertex colours once, then toggled per render.
const hash3 = (x, y, z) => { const s = Math.sin(x * 127.1 + y * 311.7 + z * 74.7) * 43758.5453; return s - Math.floor(s); };
function noise3(x, y, z) {
  const xi = Math.floor(x), yi = Math.floor(y), zi = Math.floor(z);
  const sm = (t) => t * t * (3 - 2 * t);
  const u = sm(x - xi), v = sm(y - yi), w = sm(z - zi);
  let out = 0;
  for (let dx = 0; dx < 2; dx++) for (let dy = 0; dy < 2; dy++) for (let dz = 0; dz < 2; dz++) {
    out += (dx ? u : 1 - u) * (dy ? v : 1 - v) * (dz ? w : 1 - w) * hash3(xi + dx, yi + dy, zi + dz);
  }
  return out;
}
function mottle(name) {
  for (const m of meshesUnder(node(name))) {
    const g = m.geometry;
    if (!g.attributes.color) {
      g.computeBoundingBox();
      const freq = 7 / g.boundingBox.getSize(new THREE.Vector3()).length();
      const pos = g.attributes.position, col = new Float32Array(pos.count * 3);
      const base = m.userData.base.color, pale = new THREE.Color(0xe8cf8f), c = new THREE.Color(), v = new THREE.Vector3();
      for (let i = 0; i < pos.count; i++) {
        v.fromBufferAttribute(pos, i).multiplyScalar(freq);
        c.copy(base).lerp(pale, 0.1 + 0.55 * THREE.MathUtils.smoothstep(noise3(v.x, v.y, v.z), 0.42, 0.78));
        col[i * 3] = c.r; col[i * 3 + 1] = c.g; col[i * 3 + 2] = c.b;
      }
      g.setAttribute('color', new THREE.BufferAttribute(col, 3));
    }
    const mat = m.userData.base.clone();
    mat.color = new THREE.Color(1, 1, 1);
    mat.vertexColors = true;
    m.material = mat;
  }
}

function render(state) {
  current = state;
  clearOverlays();
  const mode = ['body', 'heart', 'liver'].includes(state.mode) ? state.mode : 'body';
  const f = state.filters || {};
  const layers = (Array.isArray(state.layers) ? state.layers : [])
    .filter((l) => ALLOWED_SCENES.has(l.sceneId))
    .filter((l) => (l.role === 'current' ? f.showCurrent !== false : f.showPast !== false));
  const anchorOrgans = layers.flatMap((l) => (l.markers || []).filter((m) => m.kind === 'anchor').map((m) => ANCHOR_ORGANS[m.anchor]));
  if (mode === 'body') bodyVisibility(f, [...BODY_REVEAL, ...anchorOrgans.filter(Boolean)]); else showOnly(detailNodes(mode));
  if (heartView) heartView.visible = mode === 'heart';
  if (ladLesion) ladLesion.visible = false;

  const notes = [];
  const latest = (pred) => layers.filter(pred).sort((a, b) => a.ageIndex - b.ageIndex)[0];

  // Imaging-reported overlays from the most recent relevant layer only.
  // The liver's look follows the latest liver *imaging* report; lab panels never change it.
  const liverImaging = layers.filter((l) => LIVER_SCENES[l.sceneId] && l.reportType !== 'lab_panel').sort((a, b) => a.ageIndex - b.ageIndex);
  const liverNow = liverImaging[0];
  const liverState = liverNow ? liverLook(liverNow) : 'neutral';
  if (mode !== 'heart' && liverState === 'nodular') {
    applyLiverState('nodular');
    notes.push('<b>Liver</b>: nodular surface contour as reported (texture is illustrative).');
  } else if (mode !== 'heart' && liverState.startsWith('steatosis')) {
    applyLiverState(liverState);
    notes.push(`<b>Liver</b>: ${gradeText(liverNow)}fatty infiltration as reported. Texture extent follows the reported grade — illustrative, not a fat measurement.`);
  }
  // Compare: earliest vs latest liver imaging report side by side (earlier on the left).
  let compareBox = null;
  if (mode === 'liver' && f.compare) {
    if (liverImaging.length < 2) notes.push('Compare needs at least two liver imaging reports in view.');
    else compareBox = drawLiverCompare(liverImaging[liverImaging.length - 1], liverNow);
  }
  const ef = latest((l) => l.sceneId === 'HEART_EF_EDUCATIONAL');
  if (ef && mode !== 'liver') {
    pumping = true;
    notes.push(`<b>Heart</b>: reported LVEF ${ef.parameters?.reportedEfPercent ?? '?'}% — pumping animation is conceptual.`);
  }
  const lad = latest((l) => l.sceneId === 'HEART_LAD_STENOSIS_EDUCATIONAL');
  if (lad && mode !== 'liver') {
    $('xsection').style.display = 'block';
    if (highlightBranch('lad', lad.role === 'current' ? COLORS.current : COLORS.past)) {
      notes.push('<b>Heart</b>: reported LAD narrowing — the highlighted artery and plaque are illustrative, not your vessel.');
    }
    if (ladLesion && mode === 'heart') {
      const tint = lad.role === 'current' ? COLORS.current : COLORS.past;
      ladLesion.material = ladLesion.userData.base.clone();
      Object.assign(ladLesion.material, { emissive: new THREE.Color(tint), emissiveIntensity: 0.55 });
      ladLesion.visible = true;
    }
  }

  // Markers drawable in this mode.
  const drawable = [];
  for (const layer of layers) {
    for (const m of layer.markers || []) {
      if (m.kind === 'surface') {
        const part = String(m.organPart);
        const isHeart = /^(heart|HRT_|COR_)/.test(part), isLiver = /^(liver|LIV_|GALL)/.test(part);
        if ((mode === 'heart' && !isHeart) || (mode === 'liver' && !isLiver)) continue;
        if (mode === 'body' && !f.xray && !f.systems?.[isHeart ? 'cardiovascular' : 'digestive']) continue;
        const target = partTarget(m.organPart);
        if (target) drawable.push({ layer, m, target });
      } else if (m.kind === 'anchor' && mode === 'body') {
        const p = anchorPosition(m.anchor);
        if (p) drawable.push({ layer, m, p });
      }
    }
  }
  // Label the newest layer that has something to show here (plus uncertain ones).
  const labelAge = Math.min(...drawable.map((d) => d.layer.ageIndex));

  for (const { layer, m, target, p } of drawable) {
    const color = colorFor(layer, m);
    const isCurrent = layer.role === 'current';
    const opacity = isCurrent ? 1 : Math.max(0.35, 0.9 - 0.15 * (layer.ageIndex - 1));
    const labelled = f.labels !== false && !compareBox && (layer.ageIndex === labelAge || color === COLORS.uncertain);
    const cls = color === COLORS.uncertain ? 'uncertain' : isCurrent ? '' : 'past';
    if (target) {
      const pts = samplePoints(target, m.findingId * 97 + 13, isCurrent ? 36 : 16);
      if (!pts.length) continue;
      const mat = new THREE.MeshBasicMaterial({ color, transparent: true, opacity, depthWrite: false });
      const size = (mode === 'body' ? 0.0042 : 0.0024) * (isCurrent ? 1 : 0.8);
      const inst = new THREE.InstancedMesh(dot, mat, pts.length);
      const mx = new THREE.Matrix4(), q = new THREE.Quaternion(), sc = new THREE.Vector3(size, size, size);
      pts.forEach((pt, i) => inst.setMatrixAt(i, mx.compose(pt, q, sc)));
      const centroid = pts.reduce((a, pt) => a.add(pt), new THREE.Vector3()).multiplyScalar(1 / pts.length);
      inst.userData = { findingId: m.findingId, age: layer.ageIndex, centroid, points: pts };
      scene3.add(inst); overlays.push(inst); hotspots.push(inst);
      if (isCurrent) pulseMats.push(mat);
      if (labelled) addLabel(m.label, centroid, cls);
    } else {
      const s = new THREE.Mesh(new THREE.SphereGeometry(0.016, 20, 20), new THREE.MeshBasicMaterial({ color, transparent: true, opacity }));
      s.position.copy(p);
      s.userData = { findingId: m.findingId, age: layer.ageIndex, centroid: p.clone(), points: [p.clone()] };
      scene3.add(s); overlays.push(s); hotspots.push(s);
      if (labelled) addLabel(`Illustrative location · ${m.label}`, p, cls);
    }
  }

  const cur = layers.find((l) => l.role === 'current');
  for (const w of (cur?.warnings || []).slice(0, 2)) notes.push(`<span class="warn">${escapeHtml(w)}</span>`);
  $('note').innerHTML = notes.join('<br>');
  $('note').style.display = notes.length ? 'block' : 'none';
  if (state.disclaimer) $('disclaimer').textContent = state.disclaimer;

  // Move the camera only when the mode changes or a new focus target appears,
  // so filter/layer toggles keep the user's own rotation and zoom.
  const focusId = state.focusFindingId ?? null;
  const focus = hotspots.find((h) => h.userData.findingId === focusId);
  const modeChanged = mode !== lastMode;
  lastMode = mode;
  const compareKey = compareBox ? 'on' : 'off';
  const compareChanged = compareKey !== lastCompare;
  lastCompare = compareKey;
  if (focus && focusId !== flownFocus) {
    flownFocus = focusId;
    const c = focus.userData.centroid;
    const d = mode === 'body' ? 0.9 : Math.max(0.3, worldBox(FOCUS[mode].map(node)).getSize(new THREE.Vector3()).length() * 1.6);
    flyTo(c.clone(), c.clone().add(new THREE.Vector3(0.2 * d, 0.1 * d, d)));
  } else if ((modeChanged || compareChanged) && !focus) {
    if (mode === 'body') flyTo(defaultView.target.clone(), defaultView.pos.clone());
    else if (compareBox) frameBox(compareBox, 1.25);
    else frame(FOCUS[mode].map(node), FRAME_FACTOR[mode]);
  }
  if (focusId === null) flownFocus = null;
}
let lastMode = null, flownFocus = null, lastCompare = 'off';
const escapeHtml = (s) => String(s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

window.addEventListener('message', (e) => {
  if (e.origin !== ORIGIN || e.source !== window.parent || typeof e.data !== 'string') return;
  let msg;
  try { msg = JSON.parse(e.data); } catch { return; }
  if (msg?.type === 'MEDIVERSE_STATE' && msg.version === '2.0' && msg.state) render(msg.state);
});

// ---------- interaction ----------
const ray = new THREE.Raycaster(), mouse = new THREE.Vector2(), proj = new THREE.Vector3();
let down = null;
const pick = (e) => {
  const r = renderer.domElement.getBoundingClientRect();
  mouse.set(((e.clientX - r.left) / r.width) * 2 - 1, -((e.clientY - r.top) / r.height) * 2 + 1);
  ray.setFromCamera(mouse, camera);
};
// Dots are tiny, so pick in screen space: nearest dot within 14 px, newest layer first.
function pickMarker(e) {
  const r = renderer.domElement.getBoundingClientRect();
  const x = e.clientX - r.left, y = e.clientY - r.top;
  let best = null;
  for (const h of hotspots) {
    for (const p of h.userData.points) {
      proj.copy(p).project(camera);
      if (proj.z > 1) continue;
      const d = Math.hypot(((proj.x + 1) / 2) * r.width - x, ((1 - proj.y) / 2) * r.height - y);
      if (d > 14) continue;
      if (!best || h.userData.age < best.age || (h.userData.age === best.age && d < best.d)) best = { id: h.userData.findingId, age: h.userData.age, d };
    }
  }
  return best ? best.id : null;
}
renderer.domElement.addEventListener('pointerdown', (e) => { down = [e.clientX, e.clientY]; });
renderer.domElement.addEventListener('pointerup', (e) => {
  if (!down || Math.hypot(e.clientX - down[0], e.clientY - down[1]) > 5) return;
  const id = pickMarker(e);
  if (id !== null) post({ type: 'HOTSPOT_SELECTED', findingId: id });
});
renderer.domElement.addEventListener('pointermove', (e) => {
  const tip = $('tip');
  if (e.buttons) { tip.style.display = 'none'; return; }
  const onMarker = pickMarker(e) !== null;
  renderer.domElement.style.cursor = onMarker ? 'pointer' : '';
  let label = onMarker ? 'Click to see the report sentence' : null;
  if (!label && current?.mode !== 'body') {
    pick(e);
    const visible = [];
    root.traverse((m) => { if (m.isMesh && m !== skin && m.visible) visible.push(m); });
    for (const g of [heartView, ladLesion]) g?.traverse((m) => { if (m.isMesh && m.visible) visible.push(m); });
    const hit = ray.intersectObjects(visible, false).find((h) => {
      for (let o = h.object; o; o = o.parent) if (!o.visible) return false;
      return true;
    });
    label = hit ? partLabel(hit.object) : null;
  }
  if (!label) { tip.style.display = 'none'; return; }
  const r = renderer.domElement.getBoundingClientRect();
  tip.textContent = label;
  tip.style.left = `${e.clientX - r.left + 12}px`;
  tip.style.top = `${e.clientY - r.top + 12}px`;
  tip.style.display = 'block';
});

camera.position.copy(defaultView.pos);
controls.target.copy(defaultView.target);
const clock = new THREE.Clock();
const tmp = new THREE.Vector3();
renderer.setAnimationLoop(() => {
  const t = clock.getElapsedTime();
  if (anim) {
    const k = Math.min(1, (performance.now() - anim.t0) / 800);
    const s = k * k * (3 - 2 * k);
    controls.target.lerpVectors(anim.fromT, anim.target, s);
    camera.position.lerpVectors(anim.fromP, anim.pos, s);
    if (k === 1) anim = null;
  }
  if (pumping) setMorph('heart', 'Heart_Contract', Math.max(0, Math.sin(t * Math.PI * 2 * 1.1)) ** 2); // conceptual only
  const pulse = 0.65 + 0.35 * Math.sin(t * 3);
  pulseMats.forEach((m) => { m.opacity = pulse; });
  controls.update();
  renderer.render(scene3, camera);
  const r = renderer.domElement.getBoundingClientRect();
  for (const l of labels) {
    tmp.copy(l.pos).project(camera);
    const hidden = tmp.z > 1;
    l.el.style.display = hidden ? 'none' : 'block';
    l.el.style.left = `${((tmp.x + 1) / 2) * r.width}px`;
    l.el.style.top = `${((1 - tmp.y) / 2) * r.height}px`;
  }
});

render({ mode: 'body', layers: [], filters: { xray: true, systems: {} } });
post({ type: 'VIEWER_READY', supportedSceneIds: [...ALLOWED_SCENES], version: '2.0' });
loadDetailedOrgans(); // non-blocking: the body model's own liver is shown until it arrives
