#!/usr/bin/env bash
# Build every role variant of the Vietnamese CV.
# Requires XeLaTeX: pdfLaTeX silently drops every Vietnamese diacritic.
#   ./build.sh            build all roles
#   ./build.sh ai dev     build only the named roles
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if [ "$#" -gt 0 ]; then
  roles=("$@")
else
  roles=()
  for d in "$here"/roles/*/; do roles+=("$(basename "$d")"); done
fi

for role in "${roles[@]}"; do
  ( cd "$here/roles/$role" && latexmk -xelatex -interaction=nonstopmode resume.tex >/dev/null )
  out="TongThanhDat-Resume-0375718213-$role.pdf"
  cp "$here/roles/$role/resume.pdf" "$here/$out"
  miss=$(grep -c "Missing character" "$here/roles/$role/resume.log" || true)
  echo "  vi/$role -> $out ($(pdfinfo "$here/$out" | awk '/^Pages/{print $2}') page, missing glyphs: $miss)"
done
