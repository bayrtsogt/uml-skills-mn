#!/usr/bin/env bash
# skills/ доторх skill бүрийг Claude-д оруулах zip болгон dist/ руу гаргана.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/dist"
cd "$ROOT/skills"
for d in */; do
  name="${d%/}"
  rm -f "$ROOT/dist/$name.zip"
  zip -qr "$ROOT/dist/$name.zip" "$name" -x "*/references/book-ocr.md" "*.docx" "*.pdf"
  echo "dist/$name.zip"
done
