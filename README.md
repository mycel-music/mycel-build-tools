# Build tools for Mycel's MP3 encoder

Work in progress, private for now. This will hold a copy of the tools that build `mp3.wasm` (LAME) for Mycel: Emscripten
2.0.8, only the parts the build needs, and Node.js 12.18.1. So far it has only a test of the Linux copy.

| File | What it is |
|---|---|
| `encoder-source.tar.gz` | the source code and build instructions, the same file as on every Mycel site |
| `make-small-emscripten.sh` | makes the small copy from the full Emscripten package |
| `linux-files.txt` | every file in our small Linux copy, with its SHA-256 (made by `list-files.py`) |
| `test-linux.sh` | the test; GitHub runs it only when someone starts it by hand |
| `licences/` | the licences of LLVM and Binaryen, which are missing in the Emscripten package |
