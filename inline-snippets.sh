#!/bin/bash

set -uo pipefail

if [ $# -ne 2 ]; then
  echo "usage: $0 in_dir out_dir"
  echo "Example:"
  echo "$0 docs-py docs-inlined"
  exit 1
fi

in=$1
out=$2

rm -rf "$out" && cp -r "$in" "$out"

# for each md/mdx
find "$out" -name "*.md*" | while read f; do

  # for each import
  grep -oE "^import \w+ from ['\"]/snippets/[^'\"]+['\"]" "$f" | while read -r _ name _ path; do

    # get import path
    path=${path//\'/}; path=${path//\"/}; path=${path//;/}
    p="orig-docs/src$path"

    # report if missing path
    [ -f "$p" ] || { echo "MISSING $p"; continue; }

    # swap tag with snippet
    sed -i "/^ *<$name *\/>$/{r $p
d}" "$f"

  done

  # remove import lines
  sed -i "/^import .* from ['\"]\/snippets\//d" "$f"

done
