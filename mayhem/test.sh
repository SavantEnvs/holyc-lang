#!/usr/bin/env bash
#
# mayhem/test.sh — RUN every offline test suite of hcc's CI (machine tests, src/tests/run.sh x4, lsp-test) against the
# normal-flags ./hcc that mayhem/build.sh built. exit 0 = pass. PATCH-grade oracle: after an agent patches the source, the grader
# rebuilds (build.sh) then runs this. DELETE this file if the repo has no meaningful tests.
#
# IMPORTANT:
#  * Must assert BEHAVIOR/OUTPUT, not just exit status. The oracle has to check asserted values /
#    golden-output diffs / known-answer results — so a PATCH that "fixes" a bug by making the program
#    exit(0) (or any no-op) FAILS here. Running inputs and checking only "exit 0 / didn't crash" is
#    NOT a functional test (it's trivially reward-hackable) — use the project's real assertion suite.
#  * Do NOT build here — mayhem/build.sh already compiled the test suite (with the project's normal
#    flags). This script only RUNS the pre-built tests and reports counts. If the test runner is
#    missing, that's a build.sh bug — fail loudly rather than silently rebuilding.
#  * REQUIRED OUTPUT — a CTRF (https://ctrf.io) summary so Mayhem/the PATCH grader reads the counts:
#      - writes a CTRF JSON report to ${CTRF_REPORT:-$SRC/ctrf-report.json}, and
#      - prints a one-line `CTRF {...}` marker to stdout (same JSON, compact).
#    Only `results.summary` (with tests/passed/failed/pending/skipped/other) is required.
#    Use the emit_ctrf helper below; it computes tests = passed+failed+skipped and sets the exit
#    code (0 iff failed==0). Map your framework's output to passed/failed/skipped.
set -uo pipefail
[ -n "${SOURCE_DATE_EPOCH:-}" ] || unset SOURCE_DATE_EPOCH
: "${MAYHEM_JOBS:=$(nproc)}"   # build parallelism; env-overridable, falls back to nproc (use -j"$MAYHEM_JOBS")
cd "$SRC"

# emit_ctrf <tool> <passed> <failed> [skipped] [pending] [other]
# Writes a CTRF report (file + stdout `CTRF {...}` marker) and returns non-zero iff failed>0.
emit_ctrf() {
  local tool="$1" passed="$2" failed="$3" skipped="${4:-0}" pending="${5:-0}" other="${6:-0}"
  local tests=$(( passed + failed + skipped + pending + other ))
  cat > "${CTRF_REPORT:-$SRC/ctrf-report.json}" <<JSON
{
  "results": {
    "tool": { "name": "$tool" },
    "summary": {
      "tests": $tests,
      "passed": $passed,
      "failed": $failed,
      "pending": $pending,
      "skipped": $skipped,
      "other": $other
    }
  }
}
JSON
  printf 'CTRF {"results":{"tool":{"name":"%s"},"summary":{"tests":%d,"passed":%d,"failed":%d,"pending":%d,"skipped":%d,"other":%d}}}\n' \
    "$tool" "$tests" "$passed" "$failed" "$pending" "$skipped" "$other"
  [ "$failed" -eq 0 ]
}

# Every offline suite upstream's CI (.github/workflows/ci.yml) runs, in its order, against the
# normal-flags ./hcc and the machine tests mayhem/build.sh built. Each suite asserts computed
# values itself, so this is a known-input -> known-output oracle:
#   machine-test   src/machine/test_{aarch64,x86_64,jit,mir_arm64,mir_x86_64}: encoder/assembler/
#                  JIT/machine-IR unit tests comparing emitted bytes; each ends "<P>/<N> passed".
#   run.sh (AOT, --jit, --cflags=-O, --cflags=-fno-inline -fno-reg-promote): compiles every
#                  src/tests/*.HC with ./hcc (after building libtos from the tree into
#                  build/test-prefix), RUNS it and fails a test that does not exit 0 or prints
#                  "FAILED" (PrintResult asserts). Ends "<P> passed, <F> failed[: names]".
#   lsp-test       `make lsp-test`: hcc compiles src/tests/lsp/run_lsp_tests.HC (a HolyC
#                  JSON-RPC client) and runs it against `hcc -lsp`; ends "lsp: <P>/<N> passed".
# Counts are summed into one CTRF report. A suite that exits non-zero or prints no summary
# counts as at least one failure.
if [ ! -x "$SRC/hcc" ]; then
  echo "error: $SRC/hcc missing — mayhem/build.sh must build it" >&2
  emit_ctrf "hcc-ci-suites" 0 1 0
  exit 1
fi

total_passed=0
total_failed=0
strip() { sed 's/\x1b\[[0-9;]*m//g'; }
# add <suite> <rc> <passed> <failed> [<min passed>]
add() {
  local suite="$1" rc="$2" p="${3:-0}" f="${4:-0}" min="${5:-1}"
  [ -n "$p" ] || p=0
  [ -n "$f" ] || f=0
  if [ "$rc" -ne 0 ] && [ "$f" -eq 0 ]; then f=1; fi
  # Far fewer passes than the suite has means the runner did not really run it.
  if [ "$p" -lt "$min" ] && [ "$f" -eq 0 ]; then f=1; fi
  echo "== $suite: passed=$p failed=$f (rc=$rc)"
  total_passed=$((total_passed + p))
  total_failed=$((total_failed + f))
}
log=$(mktemp "${TMPDIR:-/tmp}/hcc-test.XXXXXX")

# 1) make machine-test (built by build.sh; minimum counts are a little under today's).
for t in test_aarch64 test_x86_64 test_jit test_mir_arm64 test_mir_x86_64; do
  case "$t" in
    test_aarch64) min=150 ;; test_x86_64) min=140 ;; test_jit) min=5 ;;
    test_mir_arm64) min=25 ;; test_mir_x86_64) min=18 ;;
  esac
  if [ ! -x "$SRC/src/machine/$t" ]; then
    echo "error: src/machine/$t missing — mayhem/build.sh must build it" >&2
    add "machine/$t" 1 0 1
    continue
  fi
  (cd "$SRC/src/machine" && "./$t") 2>&1 | tee "$log"
  rc=${PIPESTATUS[0]}
  line=$(strip < "$log" | grep -E '^[0-9]+/[0-9]+ passed' | tail -1)
  p=$(echo "$line" | sed -nE 's|^([0-9]+)/([0-9]+) passed.*|\1|p')
  n=$(echo "$line" | sed -nE 's|^([0-9]+)/([0-9]+) passed.*|\2|p')
  add "machine/$t" "$rc" "$p" "$(( ${n:-0} - ${p:-0} ))" "$min"
done

# 2) src/tests/run.sh in the four configurations CI uses. The suite has 83 tests (32_sql.HC is
#    skipped upstream: it needs sqlite3).
for mode in aot --jit --cflags=-O '--cflags=-fno-inline -fno-reg-promote'; do
  if [ "$mode" = aot ]; then set --; else set -- "$mode"; fi
  HCC="$SRC/hcc" HCC_BUILD="$SRC/build" sh "$SRC/src/tests/run.sh" "$@" 2>&1 | tee "$log"
  rc=${PIPESTATUS[0]}
  line=$(strip < "$log" | grep -E '^[0-9]+ passed, [0-9]+ failed' | tail -1)
  p=$(echo "$line" | sed -nE 's/^([0-9]+) passed.*/\1/p')
  f=$(echo "$line" | sed -nE 's/^[0-9]+ passed, ([0-9]+) failed.*/\1/p')
  add "run.sh $mode" "$rc" "$p" "$f" 70
done

# 3) make lsp-test (upstream's recipe: libtos into build/test-prefix, then the HolyC client).
make -C "$SRC" lsp-test 2>&1 | tee "$log"
rc=${PIPESTATUS[0]}
line=$(strip < "$log" | grep -E '^lsp: [0-9]+/[0-9]+ passed' | tail -1)
p=$(echo "$line" | sed -nE 's|^lsp: ([0-9]+)/([0-9]+) passed.*|\1|p')
n=$(echo "$line" | sed -nE 's|^lsp: ([0-9]+)/([0-9]+) passed.*|\2|p')
add "lsp-test" "$rc" "$p" "$(( ${n:-0} - ${p:-0} ))" 45

rm -f "$log"
emit_ctrf "hcc-ci-suites" "$total_passed" "$total_failed" 0
