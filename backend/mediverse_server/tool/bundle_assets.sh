#!/usr/bin/env bash
# Copies the runtime data the server reads into ./assets so Serverpod Cloud
# deploys include it: the generated synthetic dataset (seeded on first boot)
# and the demo report fixtures (demo library + pre-labelled extraction).
# Locally the server reads the monorepo originals; on Cloud the monorepo root
# is absent, so ProjectPaths falls back to ./assets (same sub-paths).
# Re-run after regenerating datasets/generated or editing fixtures/reports.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
root="$(cd "$here/../.." && pwd)"
dst="$here/assets"
rm -rf "$dst/datasets" "$dst/fixtures"
mkdir -p "$dst/datasets/generated" "$dst/fixtures/reports"
cp "$root"/datasets/generated/*.csv "$dst/datasets/generated/"
rsync -a --exclude 'eval/' --exclude '*.py' "$root/fixtures/reports/" "$dst/fixtures/reports/"
echo "Bundled runtime data into $dst"
