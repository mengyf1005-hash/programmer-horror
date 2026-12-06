#!/bin/sh
# Tests for One Sentence of Programmer Horror — u-hamsyh-one-sentence-of-programmer-horror-7adfc317
# Verifies: single line, <=200 chars, one sentence, deterministic output,
# output matches line.txt, no personal information.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
LEN=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "164 chars, <= 200" test "$LEN" -le 200
check "char count is 164" test "$LEN" -eq 164
check "exactly one sentence (one terminal period)" test "$(grep -o '\.' line.txt | wc -l | tr -d ' ')" -eq 1
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "mentions the midnight pager" grep -q "At midnight my pager woke me" line.txt
check "mentions the shut-down service" grep -q "service we shut down last year" line.txt
check "mentions forty percent of traffic" grep -q "forty percent of our traffic" line.txt
check "punch line: nobody knows where it runs" grep -q "no one could say where it was running" line.txt
check "no lists / no setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/prog-horror-out1 /tmp/prog-horror-out2
MAKEFUN_OUTPUT_DIR=/tmp/prog-horror-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/prog-horror-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/prog-horror-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/prog-horror-out1/entry.txt /tmp/prog-horror-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/prog-horror-out1/entry.txt line.txt
check "entry.txt is 164 bytes" test "$(wc -c < /tmp/prog-horror-out1/entry.txt | tr -d ' ')" -eq 164
check "entry.txt is a single line" test "$(grep -c '' /tmp/prog-horror-out1/entry.txt)" -eq 1

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no wallet addresses in deliverables" sh -c '! grep -E "[1-9A-HJ-NP-Za-km-z]{32,44}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
