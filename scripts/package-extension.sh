#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

VERSION="$(node -p "require('./extension/manifest.json').version")"
OUT_DIR="dist"
ZIP_NAME="hackmirror-extension-${VERSION}.zip"

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR/$ZIP_NAME"

# manifest.json 必须在 zip 根目录，不能多套一层 extension/
(
  cd extension
  zip -r "../$OUT_DIR/$ZIP_NAME" . \
    -x '*.DS_Store' -x '__MACOSX/*' -x '*.zip'
)

echo
echo "打包完成：$OUT_DIR/$ZIP_NAME"
echo
unzip -l "$OUT_DIR/$ZIP_NAME"
