# PR #192: owl_text_wordwrap counts columns

**Verdict: PARTIAL.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr192`. `wt-mt192` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR tester.c: 3 failures (tests 14-16, the byte-vs-column cases), as claimed. PR: 544 tests PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Injected zephyrs of class wrap-test (wordwrap filter set to it). **Accents:** master wraps at about 45 columns, the PR fills the line. **CJK:** the PR fills by column. **Emoji (U+1F600): the PR overflows.** BarnOwl's mk_wcwidth table has no emoji range and counts U+1F600 as 1 column, while terminals draw 2. The PR wraps 22 emoji pairs as about 66 columns, but they need 110 and run past the 100-col screen edge (`live-pr-default.png`). Master wrapped too early but never overflowed. This is a pre-existing wcwidth.c limitation, but it contradicts the PR body's claim that emoji wrapping is fixed.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Check emoji wrapping in a real terminal (`filter wordwrap class ^x$`, receive a line of emoji). Consider updating wcwidth.c to Unicode 9+ wide ranges.
- The CJK glyphs show as boxes in the screenshots because the renderer font lacks them. Check column alignment visually in a real terminal.

## Screenshots

### compare-1.png

![compare-1.png](compare-1.png)

### compare-default.png

![compare-default.png](compare-default.png)

### live-master-1.png

![live-master-1.png](live-master-1.png)

### live-master-default.png

![live-master-default.png](live-master-default.png)

### live-pr-1.png

![live-pr-1.png](live-pr-1.png)

### live-pr-default.png

![live-pr-default.png](live-pr-default.png)

