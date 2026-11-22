#!/usr/bin/env bash
# Copies the 3DBlend body asset into the Flutter web viewer (web/anatomy/assets).
# Source: viewer/3DBlend (upstream clone, untouched). Copies are git-ignored.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
src="${BLEND_DIR:-$here/../../viewer/3DBlend}"
dst="$here/web/anatomy/assets"
mkdir -p "$dst"
cp "$src/export/astronaut_digital_twin.glb" "$dst/"
cp "$src/manifests/astronaut_visualization_contract.json" "$dst/"
cp "$src/manifests/astronaut_body_regions.json" "$dst/"
# Optional: compress the body model (15 MB -> ~3 MB) with gltfpack, keeping
# node names, materials and extras the viewer needs. The viewer loads the
# .meshopt.glb when present and falls back to the original otherwise.
#   GLTFPACK="node /path/to/gltfpack/cli.js" ./tool/sync_anatomy_assets.sh
#   (or GLTFPACK="npx --yes gltfpack@1.3.0")
if [ -n "${GLTFPACK:-}" ]; then
  $GLTFPACK -i "$dst/astronaut_digital_twin.glb" -o "$dst/astronaut_digital_twin.meshopt.glb" -cc -kn -km -ke
  rm "$dst/astronaut_digital_twin.glb"   # keep deploys small; source stays in viewer/3DBlend
  echo "Compressed body model -> $dst/astronaut_digital_twin.meshopt.glb"
fi
echo "Copied 3DBlend assets into $dst"
