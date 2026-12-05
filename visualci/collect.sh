#!/usr/bin/env bash
# Collect jsPDF's committed reference PDFs (the expected output of its tests) for VisualCI.
# Encrypted references are left out: they open only with their password.
set -euo pipefail
out=${1:-visualci-out}
rm -rf "$out"; mkdir -p "$out"
find test/reference -name '*.pdf' ! -name 'encrypted*' | while read -r f; do
  rel=${f#test/reference/}
  mkdir -p "$out/$(dirname "$rel")"
  cp "$f" "$out/$rel"
done
echo "collected $(find "$out" -name '*.pdf' | wc -l) PDFs"
