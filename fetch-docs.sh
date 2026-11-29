#!/usr/bin/env bash
set -euo pipefail

COMMIT=cfe3a00f8f92fd702db82928a4ab28c577cb1064

[ -d orig-docs ] || git clone https://github.com/langchain-ai/docs.git orig-docs
git -C orig-docs checkout -q "$COMMIT"

rm -rf docs
mkdir -p docs
cp -r orig-docs/src/oss/langchain docs/langchain
cp -r orig-docs/src/oss/langgraph docs/langgraph

# Python-only setup: frontend/ is JS UI docs; changelogs excluded for now (later: separate changelog KB)
rm -rf docs/*/frontend docs/*/changelog-*.mdx
