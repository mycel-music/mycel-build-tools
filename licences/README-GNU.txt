Why there are GNU licences here

The Linux programs in bin/ and lib/ use names from libstdc++, GNU's C++
library, but do not load it from the system. So it is very likely built into
them. libstdc++ is under the GNU General Public License, version 3
(GPL-3.0.txt), with the GCC Runtime Library Exception, version 3.1
(GCC-Runtime-Library-Exception-3.1.txt).

The programs themselves keep their own licences: LLVM, clang and lld
(LLVM-clang-lld-LICENSE.TXT), Binaryen (Binaryen-LICENSE) and Emscripten
(../emscripten/LICENSE).

Mycel did not build or change these programs. They come from the official
Emscripten 2.0.8 package for Linux. We only left out parts that building
mp3.wasm does not need, and added the files in this folder. We do not know
how each part was compiled.

Both texts come from www.gnu.org (1 December 2026). The exception was a web
page there: this is its text, with new line breaks and without its links.
