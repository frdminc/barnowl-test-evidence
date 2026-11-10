# PR #196: Newline in header fields shown as ^J

**Verdict (refresh at PR head b4ac78f5, rebased on #193 4fbe72b6): PASS. The older conflict note below is obsolete.** Daniel has not reviewed it; nothing posted.

## Refresh v3 at current PR head 3cc8b50 (on #193 4fbe72b), 2026-11-10
Same method (`tools/live2.sh`, `tools/196n.pl`, `tools/shot2.py`), private tmux socket, scratch HOME. Builds: `fix-header-newline-v3` at 3cc8b50 and `integ-v3` d9f33ca; `make check` 929/929 and 1844/1844.
- Default style, #196 and integ-v3: `nl@b(inst) / mallory@{x}^JFAKE LINE: looks like body` on one header line; both @-escaping and ^J apply. Same as b4ac78f5 (the head change was test-only).

![refresh-v3-live-pr196-3cc8b50-default.png](refresh-v3-live-pr196-3cc8b50-default.png)
![refresh-v3-live-integ-d9f33ca-default.png](refresh-v3-live-integ-d9f33ca-default.png)

## Refresh at PR head b4ac78f5 (on top of #193 4fbe72b6)
Method: same as before. Fresh detached worktrees of the fork heads under `/workspace/w/n-*`, `autoreconf -fi && ./configure --with-zephyr && make && make check`, BarnOwl run with `-n` in a private `tmux -L pr190test` socket, scratch HOME under /tmp, 100x30 pane, messages faked with `BarnOwl::queue_message`. No Zephyr server, no real subscriptions, no Daniel sessions. Screens rendered from `tmux capture-pane -e` with `tools/shot2.py` (pyte+PIL; same as `shot.py` plus CJK glyphs from Noto Sans CJK and emoji from Noto Color Emoji, and a red line at the 100-column edge). Cell widths in the renders come from tmux/pyte, not from a real terminal emulator. Cursor highlighted in yellow. Before = master 1f65aee2.

- `make check` on the PR head: Files=7, Tests=913, PASS (`refresh-make-check-pr-b4ac78f5.log`). The head contains #193's commit, so it is not a standalone single commit on master any more.
- Injected sender `mallory@{x}` + newline + `FAKE LINE: looks like body`, instance `nl@b(inst)` (`tools/196n.pl`). Default style:
  - master 1f65aee2: `nlinst / malloryx`, then a forged second header line `FAKE LINE: looks like body {EXAMPLE.ORG}` (both @-markup eaten and newline honoured).
  - #193 4fbe72b6 alone: `nl@b(inst) / mallory@{x}` (escaping works), but the newline still makes a fake second line.
  - #196 b4ac78f5 and the integration branch: `nl@b(inst) / mallory@{x}^JFAKE LINE: looks like body` on one header line. Both @-escaping and ^J apply.
- Oneline style (`view -s oneline`): every build, master included, draws one line, and the sender column is truncated with `?` in place of the control character, so ^J is not visible there. This is not evidence of ^J in oneline either way. The PR's own tests cover that.

![refresh-live-master-1f65aee2-default.png](refresh-live-master-1f65aee2-default.png)
![refresh-live-pr193-4fbe72b6-default.png](refresh-live-pr193-4fbe72b6-default.png)
![refresh-live-pr196-b4ac78f5-default.png](refresh-live-pr196-b4ac78f5-default.png)
![refresh-live-integ-default.png](refresh-live-integ-default.png)
![refresh-live-pr196-b4ac78f5-1.png](refresh-live-pr196-b4ac78f5-1.png)

## Earlier evidence (2026-11-03 afternoon, older PR heads)

**Verdict: PASS (conflicts with #193).** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr196`. `wt-mt196` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 177 of 212 fail. PR: 744 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Sender `mallory\nFAKE LINE…`: master draws a second fake header line, the PR shows `mallory^JFAKE LINE…` on one line. Oneline checked.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Textual merge conflict with #193 in Default.pm and OneLine.pm, as the PR body predicts. It needs a rebase onto whichever merges first.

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

