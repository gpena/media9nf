#!/bin/sh
# Build the media9nf manual and the CTAN upload archive media9nf.zip.
# Usage: ./build.sh
set -eu

cd "$(dirname "$0")"
PKG=media9nf
FILES="$PKG.sty $PKG-doc.tex $PKG-example-article.tex $PKG-example-beamer.tex
$PKG-sample.mp4 $PKG-poster.png README.md CHANGELOG.md"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# Build the manual in a scratch directory so no auxiliary files are left here.
cp $FILES "$work/"
(
  cd "$work"
  for run in 1 2; do
    pdflatex -interaction=nonstopmode -halt-on-error "$PKG-doc.tex" >/dev/null
  done
)
cp "$work/$PKG-doc.pdf" .

# Assemble the archive: one top-level directory, no hidden or generated files.
mkdir "$work/zip" "$work/zip/$PKG"
cp $FILES "$PKG-doc.pdf" "$work/zip/$PKG/"
rm -f "$PKG.zip"
(cd "$work/zip" && zip -q -r -X "$OLDPWD/$PKG.zip" "$PKG")

echo "Built $PKG-doc.pdf and $PKG.zip:"
unzip -l "$PKG.zip"
