#!/bin/sh
# Rendert alle PDFs in diesem Ordner als PNG-Vorschau (benötigt Ghostscript).
set -eu
cd "$(dirname "$0")"

for pdf in *.pdf; do
  png="${pdf%.pdf}.png"
  echo "$pdf -> $png"
  gs -q -dSAFER -dBATCH -dNOPAUSE \
    -sDEVICE=pngalpha -r144 -dUseCropBox \
    -dFirstPage=1 -dLastPage=1 \
    -dTextAlphaBits=4 -dGraphicsAlphaBits=4 \
    -o "$png" "$pdf"
done
