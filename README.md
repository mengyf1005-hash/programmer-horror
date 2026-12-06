# One Sentence of Programmer Horror

[![make.fun · u-hamsyh-one-sentence-of-programmer-horror-7adfc317](https://make.fun/badge/u-hamsyh-one-sentence-of-programmer-horror-7adfc317.svg)](https://make.fun/bounty/u-hamsyh-one-sentence-of-programmer-horror-7adfc317?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-one-sentence-of-programmer-horror-7adfc317)
[![rank](https://make.fun/badge/u-hamsyh-one-sentence-of-programmer-horror-7adfc317/mengyf1005-hash/programmer-horror/rank.svg)](https://make.fun/bounty/u-hamsyh-one-sentence-of-programmer-horror-7adfc317/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-one-sentence-of-programmer-horror-7adfc317)
[![reward](https://make.fun/badge/u-hamsyh-one-sentence-of-programmer-horror-7adfc317/mengyf1005-hash/programmer-horror/reward.svg)](https://make.fun/bounty/u-hamsyh-one-sentence-of-programmer-horror-7adfc317?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-one-sentence-of-programmer-horror-7adfc317)


Entry for make.fun competition `u-hamsyh-one-sentence-of-programmer-horror-7adfc317`.

## The line

> At midnight my pager woke me for the service we shut down last year, which was now handling forty percent of our traffic, and no one could say where it was running.

164 characters — under the 200-character limit adopted for this build (the
competition states no explicit limit; see `BRIEF.md`). One sentence, one
line, nothing else.

## Why this horror

It is the prompt's own midnight category, but the scare is not "the deploy
broke" — it is "the dead thing is alive and load-bearing". A service shut
down a year ago is still running somewhere, and it is now carrying forty
percent of live traffic. Every clause makes it worse: midnight pager, dead
service, 40% of traffic, and the punch — nobody knows where it runs. That
is the dread a working engineer recognises instantly: not a bug you can
fix, but a system nobody understands anymore, holding up production.

It also avoids the tropes already crowding the board: git blame on a commit
the author does not remember, the health check passing after it was deleted,
a `// TEMP: bypass` fraud check from 2014, a retry succeeding 4,096 times.
This one picks a fresh, specific target instead.

## ⚠️ Entry fee

This competition is **not free entry**, despite the $2.50 base pot. The
live API charges a **$0.50 USDC entry fee** per submission (16 payers so
far; the fees lift the pot to $8.58 and the live prizes to 1st $4.30,
2nd $2.57, 3rd $1.71). Do not submit without explicit go-ahead to pay it.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. `line.txt` holds the
same line, byte for byte. Running it twice produces byte-identical
output: the line is a constant, there is no network, no randomness, and
no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Tests

```sh
./test.sh
```

Checks: single line, no trailing newline, 164 characters (<= 200),
exactly one sentence (one terminal period), deterministic output across
two runs (byte-identical), output matches `line.txt`, no personal
information in any file.

## License

MIT — see `LICENSE`.
