#!/bin/bash

if [ $# -ne 1 ]; then
  echo "usage: $0 dir"
  echo "Example:"
  echo "$0 docs-final"
  exit 1
fi

dir=$1

echo "fences (expect 0):  $(grep -rnE '^ *:::' "$dir" | wc -l)"
echo "tags (expect 0):    $(grep -rnE '<\w+(Py|Js) */>' "$dir" | wc -l)"
echo "pages (expect 97):  $(find "$dir" -name "*.md*" | wc -l)"
