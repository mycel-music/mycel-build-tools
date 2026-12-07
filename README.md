# Build tools for Mycel's MP3 encoder

Mycel converts music in the browser. Its MP3 encoder, `mp3.wasm`, contains **LAME**, which anyone may change and build
again. These are the tools for that: **Emscripten 2.0.8** (only the parts this build needs) and **Node.js 12.18.1** (the
official packages, unchanged), for Mac and for Linux on Intel or AMD. They are kept here so that the build still works if
the original downloads go away.

**Download them from the [release](https://github.com/mycel-music/mycel-build-tools/releases/tag/emscripten-2.0.8).**
The steps are in `README.md` inside `encoder-source.tar.gz`. That is the source code of LAME and of the other encoder
parts. Every Mycel site that sends `mp3.wasm` offers it too, at `/third-party`. LAME is made by the
[LAME project](https://lame.sourceforge.io/).

| File | What it is |
|---|---|
| `encoder-source.tar.gz` | the source code and build instructions; the tests here use it |
| `SHA256SUMS` | the checksums of the four files in the release |
| `make-small-emscripten.sh` | makes a small copy from the full Emscripten package |
| `pack.py` | packs a small copy without anything about the computer it was packed on |
| `linux-files.txt` | every file in the small Linux copy, with its SHA-256 (made by `list-files.py`) |
| `test-linux.sh` | makes the Linux copy from the official packages and builds with it |
| `test-packed.sh` | builds with the packed Linux files from the release |
| `build-offline.sh` | the build step of both tests, with the network blocked |
| `licences/` | licence texts that are missing in the Emscripten package: LLVM, Binaryen and, for Linux, GNU |

GitHub runs the tests only when someone with access starts them by hand.

## What was tested

- **Linux** (Ubuntu 22.04, Intel/AMD): the packed files build exactly the `mp3.wasm` that Mycel ships (SHA-256
  `85e81719250b9a667b1258143f689dda70e3e57a7e7c29ab0b4cef65c8f6eb9a`).
- **Mac** (Apple chip with Rosetta, macOS 26): the same result, tested by hand.
- Not tested: Intel Macs and other Linux versions.

The first test run with the packed files failed. Their first version held hidden Mac files. It was replaced.

## Licences

- **Emscripten:** MIT or University of Illinois/NCSA (`emscripten/LICENSE` in the package), with parts under other
  licences, such as LLVM, clang and lld (Apache 2.0 with LLVM exceptions), Binaryen (Apache 2.0), musl (MIT) and SDL's
  headers (zlib). The parts keep their notices. We added three kinds of licence text in `licences/` in the package.
- **The Linux programs** very likely contain GNU's C++ library (GPL 3 with the GCC Runtime Library Exception 3.1). See
  [`licences/README-GNU.txt`](licences/README-GNU.txt).
- **Node.js:** `LICENSE` in its package, for Node.js and the parts in it, npm included.
- **`encoder-source.tar.gz`:** each folder in it keeps its own licence. Its `README.md` says more.
- **Our own scripts and tests here** are part of Mycel: AGPL-3.0-only, see [`LICENSE`](LICENSE).
