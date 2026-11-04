# PR #192: owl_text_wordwrap counts columns

**Verdict (refresh at PR head 4fc22cd1): PASS for accents, CJK and the emoji tested.** Supersedes the older text below. Daniel has not reviewed it; nothing posted.

## Refresh at PR head 4fc22cd1
Method: same as before. Fresh detached worktrees of the fork heads under `/workspace/w/n-*`, `autoreconf -fi && ./configure --with-zephyr && make && make check`, BarnOwl run with `-n` in a private `tmux -L pr190test` socket, scratch HOME under /tmp, 100x30 pane, messages faked with `BarnOwl::queue_message`. No Zephyr server, no real subscriptions, no Daniel sessions. Screens rendered from `tmux capture-pane -e` with `tools/shot2.py` (pyte+PIL; same as `shot.py` plus CJK glyphs from Noto Sans CJK and emoji from Noto Color Emoji, and a red line at the 100-column edge). Cell widths in the renders come from tmux/pyte, not from a real terminal emulator. Cursor highlighted in yellow. Before = master 1f65aee2.

- `make check` on the PR: Files=5, Tests=550, PASS (`refresh-make-check-pr-4fc22cd1.log`).
- master 1f65aee2 with only the PR's `tester.c`: FAIL, 8 of 550: wordwrap 4, 5, 6 (byte vs column), mk_wcwidth U+1F600, U+1F389, U+231A, U+1FA90, and wordwrap 14 (22 emoji pairs at 100 cols) (`refresh-make-check-master-with-pr-tester.log`).
- Direct `mk_wcwidth` probe (`tools/wcwidth-probe.c`, `refresh-mk_wcwidth-master-vs-pr.txt`): master gives 1 for U+1F600, U+1F44D, U+1F680, U+1F9D1, U+2615, U+231A; the PR gives 2. CJK is 2 and ASCII/é 1 on both.
- Live, 100-column pane, wordwrap filter on class wrap-test: master wraps all of these lines early, well short of 100 columns. The PR fills accents, CJK and the emoji lines (22 😀😀 pairs; 20 × `ok👍🚀☕`) to the line and nothing passes the 100-column edge (red line).
- Glyphs: this time the renderer has CJK (Noto Sans CJK) and emoji (Noto Color Emoji) fonts, so the characters are drawn, not boxes. But the column layout in the PNGs comes from tmux and pyte's width tables, which agree with the PR's widths. It shows what BarnOwl sends, and it does not prove how a given terminal emulator draws it.

![refresh-live-master-1f65aee2-default.png](refresh-live-master-1f65aee2-default.png)
![refresh-live-pr-4fc22cd1-default.png](refresh-live-pr-4fc22cd1-default.png)
![refresh-live-master-1f65aee2-1.png](refresh-live-master-1f65aee2-1.png)
![refresh-live-pr-4fc22cd1-1.png](refresh-live-pr-4fc22cd1-1.png)

Not checked: iTerm2 and Ghostty. Terminal.app: width pass verified by a screenshot from Daniel's Mac (not in this repo).

## Earlier evidence (2026-11-03 afternoon, older PR heads)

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

