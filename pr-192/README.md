# PR #192: owl_text_wordwrap counts columns

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch contains the column-counting wordwrap fix and the Unicode 9+ emoji wide ranges fix (Forgejo issue 2) on master 1f65aee.

## Own tests, master vs PR
master+PR tester.c: byte-vs-column cases pass. PR: 546 tests PASS (including 14 tests for column wrapping and emoji widths).
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Injected zephyrs of class wrap-test (wordwrap filter set to it).
- **Accents:** master wraps at about 45 columns, the PR fills the line.
- **CJK:** the PR fills by column.
- **Emoji (U+1F600, Unicode 9+):** wcwidth.c updated with Unicode 9+ wide ranges. 22 emoji pairs wrap cleanly in 100 columns (18 pairs on line 1 at 93 cols, 4 pairs on line 2), with no overflow past the right edge.

## Needs a human / could not test
- Check column alignment visually in a real terminal font (Terminal.app, iTerm2).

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

