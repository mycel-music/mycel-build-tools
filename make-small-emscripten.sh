#!/bin/bash
# make-small-emscripten.sh <Emscripten 2.0.8 "install" folder> <new folder> <LLVM licence> <Binaryen licence> [more files for licences/]
# For Linux, also the three GNU files (tools/dl-gnu-licences/: GPL-3.0.txt, GCC-Runtime-Library-Exception-3.1.txt, README-GNU.txt).
# The licences: llvm/LICENSE.TXT at 1a7a9efec3cf872dcf3e1a6e6fe39e797c4d9fc6, and Binaryen's LICENSE at b8b457dda.
# Copies only what rebuild-mp3.sh needs (tried on macOS, 1 Dec 2026: the same mp3.wasm). The Linux copy is made the same way, but no build was tried with it.
set -euo pipefail
FROM=$(cd "$1" && pwd); mkdir "$2"; TO=$(cd "$2" && pwd)
(cd "$FROM" && tar -cf - --exclude './emscripten/node_modules' --exclude './emscripten/tests' --exclude './emscripten/third_party' \
  --exclude './emscripten/docs' --exclude './emscripten/media' --exclude './emscripten/cache' \
  --exclude './emscripten/tools/ports/mpg123.py' --exclude './emscripten/tools/websocket_to_posix_proxy' --exclude '*/__pycache__' .) | tar -xf - -C "$TO"
mkdir -p "$TO/emscripten/node_modules" "$TO/emscripten/third_party"
cp -R "$FROM/emscripten/node_modules/acorn" "$TO/emscripten/node_modules/"
cp -R "$FROM/emscripten/third_party/terser" "$TO/emscripten/third_party/"
mkdir "$TO/licences"
cp "$3" "$TO/licences/LLVM-clang-lld-LICENSE.TXT"
cp "$4" "$TO/licences/Binaryen-LICENSE"
for more in "${@:5}"; do cp "$more" "$TO/licences/"; done
