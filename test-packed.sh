#!/bin/bash
# Tests the packed Linux files exactly as people will download them, on an Intel Linux computer.
# test-packed.sh <folder with the downloaded files> <new folder to work in>
# 1. Checks the four downloads against SHA256SUMS.
# 2. Unpacks the Linux ones and compares every Emscripten file with linux-files.txt.
# 3. Builds mp3.wasm with them, with the network blocked, and compares it with the one Mycel ships.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
FILES=$(cd "$1" && pwd); mkdir "$2"; W=$(cd "$2" && pwd); cd "$W"
[ "$(uname -sm)" = "Linux x86_64" ] || { echo "This needs Linux on Intel or AMD (x86_64)."; exit 1; }

echo "== 1. Check the downloads"
(cd "$FILES" && sha256sum -c "$HERE/SHA256SUMS")

echo "== 2. Unpack and compare every file"
mkdir small node
tar -xJf "$FILES/emscripten-2.0.8-linux-small.tar.xz" -C small
tar -xJf "$FILES/node-v12.18.1-linux-x64.tar.xz" -C node
python3 -I "$HERE/list-files.py" small > files.txt
diff "$HERE/linux-files.txt" files.txt | head -40
cmp "$HERE/linux-files.txt" files.txt
echo "The same $(wc -l < files.txt) files."

echo "== 3. Build with the network blocked"
"$HERE/build-offline.sh" "$W/small" "$W/node/node-v12.18.1-linux-x64/bin/node" "$W"
echo "RESULT: the packed Linux files build exactly the mp3.wasm that Mycel ships."
