#!/usr/bin/env bash
# Builds the web page into dist/ with cranpose-build 0.6.0 or later. It opens the
# page in headless Chrome and records what the first screen runs and draws with.
# The page then builds those pipelines while its module loads, and the module
# keeps the code that the first screen skips apart. Without Chrome the page is the
# one that the first build wrote.
set -euo pipefail

if ! command -v cranpose-build >/dev/null 2>&1; then
  echo "cranpose-build 0.6.0 or later is required: https://github.com/samoylenkodmitry/cranpose-build/releases" >&2
  exit 1
fi

OUT="target/cranpose-web-page"
cranpose-build build --platform web --release --output-dir "$OUT"
PAGE="$(ls -dt "$OUT"/web/release/build-*/application | head -1)"

if [[ -e dist ]]; then
  rm -rf dist.previous
  mv dist dist.previous
fi
cp -R "$PAGE" dist

echo "Web page written to dist/index.html"
