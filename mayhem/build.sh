#!/usr/bin/env bash
#
# mayhem/build.sh — build hcc (the HolyC compiler) twice with upstream's own CMake build:
#
#   build/         normal Release flags  -> ./hcc          (upstream's layout; runs the upstream suite)
#   build/fuzz/    ASan+UBSan + SanCov   -> build/fuzz/hcc (every Mayhem target is this binary,
#                                                             fuzzed as a file-input / stdin CLI)
#
# Both build dirs live under build/ (the fuzz one is build/fuzz/cmake), which upstream's .gitignore already ignores, so
# `git clean -ffdX` removes their configure state. hcc reads the HolyC standard header
# <prefix>/include/tos.HH on every compile; the fuzz binary's INSTALL_PREFIX is baked to
# /mayhem/build/fuzz/prefix (read-only use), which this script fills from src/holyc-lib/tos.HH.
set -euo pipefail

[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH

: "${SANITIZER_FLAGS=-fsanitize=address,undefined -fno-sanitize-recover=all -fno-omit-frame-pointer}"
: "${DEBUG_FLAGS:=-g -gdwarf-3}"
: "${CC:=clang}" ; : "${CXX:=clang++}" ; : "${LIB_FUZZING_ENGINE:=-fsanitize=fuzzer}"
: "${MAYHEM_JOBS:=$(nproc)}"
: "${COVERAGE_FLAGS=}"
export SANITIZER_FLAGS DEBUG_FLAGS CC CXX LIB_FUZZING_ENGINE MAYHEM_JOBS COVERAGE_FLAGS

cd "$SRC"

# 1) Oracle build: upstream's Release build (HCC_ENABLE_JIT=on as upstream's Makefile does),
#    normal flags, no sanitizers, in upstream's own build dir. Output lands at ./hcc
#    (CMAKE_RUNTIME_OUTPUT_DIRECTORY=../), where src/tests/run.sh and the tests that run the
#    compiler themselves (../../hcc) expect it.
cmake -S src -B build -G 'Unix Makefiles' \
    -DCMAKE_BUILD_TYPE=Release \
    -DHCC_ENABLE_JIT=on \
    -DCMAKE_C_FLAGS="$COVERAGE_FLAGS" \
    -DCMAKE_EXE_LINKER_FLAGS="$COVERAGE_FLAGS"
cmake --build build -j"$MAYHEM_JOBS"
test -x hcc

# 2) Fuzz build: the whole compiler (hcc + its tasm machine library) instrumented with the
#    sanitizers, SanCov edge coverage (-fsanitize=fuzzer-no-link) and DWARF 3 debug info.
#    LeakSanitizer is turned off at build time by linking mayhem/lsan_off.c (hcc's memory is
#    arena-based and never freed, so LSan would fire on every run).
mkdir -p build/fuzz/prefix/include
cp src/holyc-lib/tos.HH build/fuzz/prefix/include/tos.HH
# UBSan relaxations (only when UBSan is on; ASan and the rest of UBSan stay halting):
#   alignment — aostr.c's string hash reads the input 8 bytes at a time through a `const u64 *`
#               cast (aostr.c:787), so every compile trips it on the first identifier.
#   nonnull-attribute — ir-regalloc.c:1517 calls qsort(NULL, 0, ...) for a function with no live
#               ranges, which every program with a Main() reaches.
#   shift-base — the aarch64 encoder builds instruction words with `(uint16_t)op << 21`, an int
#               shift that overflows for most opcodes (machine/enc_arm64.c:214), on every aarch64 compile.
UBSAN_RELAX=""
case "$SANITIZER_FLAGS" in *undefined*) UBSAN_RELAX="-fno-sanitize=alignment,nonnull-attribute,shift-base" ;; esac
FUZZ_CFLAGS="$SANITIZER_FLAGS $UBSAN_RELAX -fsanitize=fuzzer-no-link $DEBUG_FLAGS -O1"
$CC $FUZZ_CFLAGS -c mayhem/lsan_off.c -o build/fuzz/lsan_off.o
cmake -S src -B build/fuzz/cmake -G 'Unix Makefiles' \
    -DCMAKE_BUILD_TYPE=None \
    -DHCC_ENABLE_JIT=on \
    -DCMAKE_INSTALL_PREFIX="$SRC/build/fuzz/prefix" \
    -DCMAKE_C_FLAGS="$FUZZ_CFLAGS" \
    -DCMAKE_EXE_LINKER_FLAGS="$FUZZ_CFLAGS $SRC/build/fuzz/lsan_off.o"
cmake --build build/fuzz/cmake -j"$MAYHEM_JOBS"
test -x build/fuzz/hcc

# 3) build/fuzz/hcc-input: the same fuzz objects, fronted by mayhem/hcc_input_main.c, for the
#    file-input targets. hcc only compiles a file whose name ends in .HC (src/cli.c
#    cliGetFileType), and Mayhem stages each test case under its own name, so the front end copies
#    `@@` to a private $TMPDIR/.../input.HC and calls upstream's main unchanged. Upstream's main is
#    renamed in CMake's own main.c.o (objcopy --redefine-sym: the -Dmain=hcc_main idiom without
#    re-deriving CMake's compile line), and the binary is linked with CMake's own link line.
$CC $FUZZ_CFLAGS -c mayhem/hcc_input_main.c -o build/fuzz/hcc_input_main.o
OBJCOPY=$(command -v llvm-objcopy || command -v objcopy)
"$OBJCOPY" --redefine-sym main=hcc_main build/fuzz/cmake/CMakeFiles/hcc.dir/main.c.o build/fuzz/hcc_main.o
link_cmd=$(sed -e "s| CMakeFiles/hcc.dir/main.c.o | $SRC/build/fuzz/hcc_main.o $SRC/build/fuzz/hcc_input_main.o |" \
               -e "s| -o $SRC/build/fuzz/hcc | -o $SRC/build/fuzz/hcc-input |" \
               -e "s| -Xlinker --dependency-file=[^ ]*||" \
               build/fuzz/cmake/CMakeFiles/hcc.dir/link.txt)
case "$link_cmd" in *hcc_input_main.o*hcc-input*) ;; *) echo "error: could not derive the hcc-input link line" >&2; exit 1 ;; esac
(cd build/fuzz/cmake && eval "$link_cmd")
test -x build/fuzz/hcc-input
echo "built $SRC/build/fuzz/hcc + hcc-input (fuzz) and $SRC/hcc (oracle)"

# 4) Upstream's machine-layer unit tests (`make machine-test` in its Makefile/CI: the assembler,
#    both encoders, the JIT and the machine IR), with upstream's own Makefile and flags, so
#    mayhem/test.sh only runs them. Outputs are in src/machine, ignored by its .gitignore.
make -C src/machine CC=cc -j"$MAYHEM_JOBS"
for t in test_aarch64 test_x86_64 test_jit test_mir_arm64 test_mir_x86_64; do test -x "src/machine/$t"; done
