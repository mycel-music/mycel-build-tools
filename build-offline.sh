#!/bin/bash
# Both tests use this: builds mp3.wasm with the network blocked and compares it with the one Mycel ships.
# build-offline.sh <small Emscripten copy> <node program> <folder to work in>
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
SMALL=$(cd "$1" && pwd); NODE=$(cd "$(dirname "$2")" && pwd)/$(basename "$2"); W=$(cd "$3" && pwd); cd "$W"
mkdir kit
tar -xzf "$HERE/encoder-source.tar.gz" -C kit
offline() { sudo unshare -n -- sudo -u "$(id -un)" env PATH="$PATH" HOME="$HOME" PYTHONDONTWRITEBYTECODE=1 "$@"; }
offline true
if offline curl -s --max-time 10 -o /dev/null https://nodejs.org; then echo "The network is not blocked."; exit 1; fi
echo "The network is blocked."
if ! offline "$W/kit/mycel-encoder-source/rebuild-mp3.sh" "$SMALL" "$NODE" "$W/out" > build.log 2>&1; then
  tail -40 build.log
  tail -60 out/work/src/wasm/lame/lame-src/build/config.log || true
  exit 1
fi
tail -2 build.log
echo "85e81719250b9a667b1258143f689dda70e3e57a7e7c29ab0b4cef65c8f6eb9a  out/mp3.wasm" | sha256sum -c -
