#!/usr/bin/env bash
# Builds the site marks (white artwork, transparent) into ../public/brand/ as SVG,
# and PDFs into ./out/ for the one pager. Needs pdflatex and poppler (pdftocairo).
set -euo pipefail
cd "$(dirname "$0")"
declare -A NAME=([A]=master [D]=integral [E]=risk-to-trust [L]=lockup)
mkdir -p out
for v in A D E L; do
  n=${NAME[$v]}
  pdflatex -interaction=batchmode -output-directory=out -jobname="$n" "\def\V{$v}\def\S{white}\input{marks.tex}" >/dev/null
  pdftocairo -svg "out/$n.pdf" "../public/brand/$n.svg"
  rm -f "out/$n.aux" "out/$n.log"
done
