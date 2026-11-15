#!/bin/bash

strip=$1
[ "$strip" = js ] || [ "$strip" = py ] || { echo "usage: $0 js|py"; exit 1; }
[ "$strip" = js ] && keep=py || keep=js

mkdir -p docs-$keep
cd docs
find . -name "*.md*" | while read f; do
  mkdir -p "../docs-$keep/$(dirname "$f")"
  sed 's/\r$//; s/ *$//' "$f" \
    | sed '/^ *:::js/,/^ *:::$/d' \
    | sed -E '/^ *:::(python)?$/d' > "../docs-$keep/$f"
done
