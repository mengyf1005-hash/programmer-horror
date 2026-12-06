# Brief — One Sentence of Programmer Horror

Competition: `u-hamsyh-one-sentence-of-programmer-horror-7adfc317` — "One Sentence of Programmer Horror"
Sponsor: hamsyh. Base pot: $2.50; total pot at build time: $8.58 (includes entry fees).
Paid places: 3.
- 1st $4.30, 2nd $2.57, 3rd $1.71 (live bands at build time: base $1.25 / $0.75 / $0.50 plus fee share $3.05 / $1.82 / $1.21)
- Published: 2026-12-02T16:16:03Z
- Deadline: 2026-12-09T12:15:00Z (2026-12-09 20:15 Beijing)
- Submissions at build time: 19

## ⚠️ Entry fee — NOT free (correction to the task brief)

The task brief said "Free entry". The live API says otherwise:
- `entryFeeUsd: "0.50"` — a $0.50 USDC entry fee per submission
- 16 entry-fee payers, $6.08 in entry fees collected so far; that fee money is
  what lifts the pot from $2.50 to $8.58 and the live prizes above the base bands.
- Submitting this entry will cost $0.50 USDC. The parent agent / user must
  decide whether to pay it. Do NOT submit without that explicit go-ahead.
  This build is build-and-verify only, per the task.

## Task

Write one sentence of horror aimed at people who write code. The scare has
to come from the work itself: a deploy that goes wrong at midnight, a log
line that has no business existing, a test that passes when it should fail.
Each submission is a single short story, and a judge reads them two at a
time to find the one a working engineer would find most frightening. The
sharpest, most recognisable dread in the fewest words takes the largest
share of the reward.

No explicit character limit is stated in the competition description, so
this build adopts the same safe limit used by the other one-liners in this
series: one line, one sentence, at most 200 characters. The line is 164
characters, comfortably inside it.

## Constraints for this build

- Work in `~/workspace/makefun/one-liners/programmer-horror/`
- Output files: `line.txt` (the line, exactly, no trailing newline),
  `main.ts` (Node 22 program writing the line to `<output>/entry.txt`),
  `README.md`, `LICENSE` (MIT), `test.sh`, `BRIEF.md` (this file)
- Tests must verify: single line, <= 200 characters, exactly one sentence
  (one terminal period, no internal abbreviations with periods), deterministic
  byte-identical output on repeat runs, output matches `line.txt`, no network,
  no randomness, no personal information anywhere.
- Do NOT submit yet — build and verify only.
- This session started 2026-12-06 09:38 UTC, after the competition opened
  2026-12-02T16:16:03Z, so the transcript is in-window.

## Design notes

- Avoid the tropes already visible on the board (from the submissions list
  fetched 2026-12-06 09:38 UTC): git blame / a commit the author does not
  remember, the deploy health check passing after the health check was
  deleted, a `// TEMP: bypass` fraud check from 2014, a retry succeeding
  4,096 times with the same request id. All of those are taken.
- Pick a fresh, instantly recognisable dread: a service that was shut down
  a year ago is still running somewhere — and is now carrying 40% of live
  traffic. It is the prompt's own midnight-deploy category, but the scare
  is not "the deploy broke", it is "the dead thing is alive and load-bearing,
  and nobody knows where it lives". That is uncanny rather than merely
  embarrassing, which is what the judge rewards: the line a working engineer
  would find most frightening.
- The punch lands in the final clause ("no one could say where it was
  running") — the sentence escalates: midnight pager → dead service →
  40% of traffic → nobody knows where it runs. Each clause makes it worse.
- Concrete details do the work, with no gore and no jargon that needs
  explaining: midnight, pager, shut down last year, forty percent of traffic.
- "forty percent" is spelled out for a steadier, story-like read in a
  pairwise comparison; the line is still only 164 characters.
