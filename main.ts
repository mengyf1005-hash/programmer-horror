// One Sentence of Programmer Horror — u-hamsyh-one-sentence-of-programmer-horror-7adfc317
//
// One sentence, 200 characters or fewer: a horror story aimed at people
// who write code, where the scare comes from the work itself.
// This program writes that line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (164).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "At midnight my pager woke me for the service we shut down last year, which was now handling forty percent of our traffic, and no one could say where it was running.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
