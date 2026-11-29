#!/bin/bash

if [ $# -ne 3 ] || { [ "$1" != js ] && [ "$1" != py ]; }; then
  echo "usage: $0 js|py in_dir out_dir"
  echo "Example:"
  echo "$0 js docs docs-py"
  exit 1
fi

strip=$1
in=$2
out=$3

if [ "$strip" = js ]; then
  drop=js; keep=python
else
  drop=python; keep=js
fi

rm -rf "$out"
find "$in" -name "*.md*" | while read f; do
  rel=${f#"$in"/}
  mkdir -p "$out/$(dirname "$rel")"

  sed 's/\r$//; s/ *$//' "$f" | # strip \r and trailing spaces
    sed "/^ *:::$drop\$/,/^ *:::\$/d" | # delete $drop fences and their contents
    sed -E "/^ *:::($keep)?\$/d" > "$out/$rel" # delete $keep fences (keep their contents)
done
