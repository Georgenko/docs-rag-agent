#!/bin/bash

strip=$1
[ "$strip" = js ] || [ "$strip" = py ] || { echo "usage: $0 js|py"; exit 1; }

if [ "$strip" = js ]; then
  drop=js; keep=python; out=docs-py
else
  drop=python; keep=js; out=docs-js
fi

mkdir -p "$out"
cd docs
find . -name "*.md*" | while read f; do
  mkdir -p "../$out/$(dirname "$f")"

  sed 's/\r$//; s/ *$//' "$f" | # strip \r and trailing spaces
    sed "/^ *:::$drop\$/,/^ *:::\$/d" | # delete $drop fences and their contents
    sed -E "/^ *:::($keep)?\$/d" > "../$out/$f" # delete $keep fences (keep their contents)
done
