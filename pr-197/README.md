# PR #197: DEL shown as ^?

**Verdict (refresh at PR head cf875d27, rebased on #195 b530262f): PASS. The older #195 clash note below is obsolete.** Daniel has not reviewed it; nothing posted.

## Refresh v3 at current PR head 4529f34 (on #195 390b265), 2026-11-10
Same method as below (`tools/live2.sh`, `tools/197n.pl`, `tools/shot2.py`), run in a private tmux socket with a scratch HOME. Builds: `fix-humanize-del-v3` worktree at 4529f34 and the integration branch `integ-v3` d9f33ca (all 10 current PR heads); `make check` 900/900 and 1844/1844.
- Default style, #197 4529f34 and integ-v3: instance `del^?inst`, body `DEL: a^?b`, zero-width `\x{200b}`, bidi `\x{202e}`. Same as the cf875d27 result, so the #195 rework (390b265) did not change #197's behaviour.
- Oneline (`:view -s oneline`): `?` for all three, as on every build.

![refresh-v3-live-pr197-4529f34-default.png](refresh-v3-live-pr197-4529f34-default.png)
![refresh-v3-live-integ-d9f33ca-default.png](refresh-v3-live-integ-d9f33ca-default.png)
![refresh-v3-live-pr197-4529f34-1.png](refresh-v3-live-pr197-4529f34-1.png)
![refresh-v3-live-integ-d9f33ca-1.png](refresh-v3-live-integ-d9f33ca-1.png)

## Refresh at PR head cf875d27 (on top of #195 b530262f)
Method: same as before. Fresh detached worktrees of the fork heads under `/workspace/w/n-*`, `autoreconf -fi && ./configure --with-zephyr && make && make check`, BarnOwl run with `-n` in a private `tmux -L pr190test` socket, scratch HOME under /tmp, 100x30 pane, messages faked with `BarnOwl::queue_message`. No Zephyr server, no real subscriptions, no Daniel sessions. Screens rendered from `tmux capture-pane -e` with `tools/shot2.py` (pyte+PIL; same as `shot.py` plus CJK glyphs from Noto Sans CJK and emoji from Noto Color Emoji, and a red line at the 100-column edge). Cell widths in the renders come from tmux/pyte, not from a real terminal emulator. Cursor highlighted in yellow. Before = master 1f65aee2.

- `make check` on the PR head: Files=7, Tests=880, PASS, including #195's `t/BarnOwl_Style_Humanize.t`, whose test 302 now expects `^?` (`refresh-make-check-pr-cf875d27.log`).
- Injected instance `del<DEL>inst`, body `DEL: a<DEL>b  zero-width: a<U+200B>b  bidi: a<U+202E>b` (`tools/197n.pl`). Default style:
  - master: `del\x{7f}inst`, `a\x{7f}b`; zero-width and bidi characters passed through raw (invisible).
  - #195 alone: DEL `\x{7f}`, zero-width `\x{200b}`, bidi `\x{202e}`.
  - #197 and the integration branch: DEL **`^?`** in instance and body, with zero-width `\x{200b}` and bidi `\x{202e}` still shown (#195 behaviour kept).
- Oneline style shows `?` for these characters on every build (the oneline column formatting), so ^? is not visible there.

![refresh-live-master-1f65aee2-default.png](refresh-live-master-1f65aee2-default.png)
![refresh-live-pr195-b530262f-default.png](refresh-live-pr195-b530262f-default.png)
![refresh-live-pr197-cf875d27-default.png](refresh-live-pr197-cf875d27-default.png)
![refresh-live-integ-default.png](refresh-live-integ-default.png)

## Earlier evidence (2026-11-03 afternoon, older PR heads)

**Verdict: PASS (integration interaction with #195).** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr197`. `wt-mt197` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 11 of 24 fail. PR: 556 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
DEL in instance and body: master shows `\x{7f}`, the PR shows `^?`.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- With #195 merged as well, #195's test `delete, oneline` expects `\x{7f}` and fails.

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

