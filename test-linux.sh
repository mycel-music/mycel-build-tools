#!/bin/bash
# Tests the Linux copy on an Intel Linux computer. test-linux.sh <new folder to work in>
# 1. Downloads Emscripten 2.0.8 and Node 12.18.1 from their official sites and checks them.
# 2. Makes the small copy and compares every file with linux-files.txt (made from our own copy).
# 3. Builds mp3.wasm with it, with the network blocked, and compares it with the one Mycel ships.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir "$1"; W=$(cd "$1" && pwd); cd "$W"
[ "$(uname -sm)" = "Linux x86_64" ] || { echo "This needs Linux on Intel or AMD (x86_64)."; exit 1; }

echo "== 1. Download and check"
curl -fsS --retry 3 -o emscripten.tbz2 https://storage.googleapis.com/webassembly/emscripten-releases-builds/linux/e4ed6c79f4db8b175d9bbe55869b697aba9bcf2a/wasm-binaries.tbz2
curl -fsS --retry 3 -o node.tar.xz https://nodejs.org/dist/v12.18.1/node-v12.18.1-linux-x64.tar.xz
sha256sum -c - <<'SUMS'
96540a6110e079e9fa6c55c2e3ebc1f0a6a3f7fc63014b2cbfa84300c5f6ee4c  emscripten.tbz2
863f816967e297c9eb221ad3cf32521f7ac46fffc66750e60f159ed63809affa  node.tar.xz
SUMS
mkdir full node kit
tar -xjf emscripten.tbz2 -C full
tar -xJf node.tar.xz -C node
tar -xzf "$HERE/encoder-source.tar.gz" -C kit

echo "== 2. Make the small copy and compare every file"
bash "$HERE/make-small-emscripten.sh" full/install small "$HERE/licences/LLVM-LICENSE.TXT" "$HERE/licences/Binaryen-LICENSE"
python3 -I "$HERE/list-files.py" small > files.txt
diff "$HERE/linux-files.txt" files.txt | head -40
cmp "$HERE/linux-files.txt" files.txt
echo "The same $(wc -l < files.txt) files."
rm -rf full   # so that the build can only use the small copy

echo "== 3. Build with the network blocked"
offline() { sudo unshare -n -- sudo -u "$(id -un)" env PATH="$PATH" HOME="$HOME" PYTHONDONTWRITEBYTECODE=1 "$@"; }
offline true
if offline curl -s --max-time 10 -o /dev/null https://nodejs.org; then echo "The network is not blocked."; exit 1; fi
echo "The network is blocked."
if ! offline "$W/kit/mycel-encoder-source/rebuild-mp3.sh" "$W/small" "$W/node/node-v12.18.1-linux-x64/bin/node" "$W/out" > build.log 2>&1; then
  tail -40 build.log
  tail -60 out/work/src/wasm/lame/lame-src/build/config.log || true
  exit 1
fi
tail -2 build.log
echo "85e81719250b9a667b1258143f689dda70e3e57a7e7c29ab0b4cef65c8f6eb9a  out/mp3.wasm" | sha256sum -c -
echo "RESULT: the Linux copy builds exactly the mp3.wasm that Mycel ships."
