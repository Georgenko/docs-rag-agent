#!/bin/bash

set -uo pipefail

rm -rf docs-inlined && cp -r docs-py docs-inlined

# for each md/mdx
find docs-inlined -name "*.md*" | while read f; do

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
