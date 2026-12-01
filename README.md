# Build tools for Mycel's MP3 encoder

Work in progress, private for now. This will hold a copy of the tools that build `mp3.wasm` (LAME) for Mycel: Emscripten
2.0.8, only the parts the build needs, and Node.js 12.18.1. So far it has only tests of the Linux copy.

| File | What it is |
|---|---|
| `encoder-source.tar.gz` | the source code and build instructions for Mycel sites, as they were when the tests were written |
| `make-small-emscripten.sh` | makes the small copy from the full Emscripten package |
| `pack.py` | packs a small copy without anything about the computer it was packed on |
| `linux-files.txt` | every file in our small Linux copy, with its SHA-256 (made by `list-files.py`) |
| `SHA256SUMS` | the checksums of the four files for the release: both small copies and both Node.js packages (unchanged) |
| `test-linux.sh` | makes the Linux copy from the official packages and builds with it |
| `test-packed.sh` | builds with the packed Linux files from a release |
| `build-offline.sh` | the build step of both tests. GitHub runs the tests only when someone starts them by hand |
| `licences/` | licence texts that are missing in the Emscripten package: LLVM, Binaryen and, for Linux, GNU (see `README-GNU.txt`) |
