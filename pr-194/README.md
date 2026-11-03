# PR #194: wrap_long_lines (off by default)

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr194`. `wt-mt194` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR t/reflow.t: dies (BarnOwl::Style::Reflow does not exist), 0 tests. PR: 664 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Default off: same as master (`compare-default.png`). Master: `set wrap_long_lines` gives "Unknown variable". PR with it on: long lines wrap at spaces, the quoted line repeats `> `, and the over-long URL is kept whole and overflows as documented.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Try it with real long Zephyr/Jabber traffic and narrow terminals, and resize while on.

## Screenshots

### compare-1.png

![compare-1.png](compare-1.png)

### compare-2.png

![compare-2.png](compare-2.png)

### compare-default.png

![compare-default.png](compare-default.png)

### live-master-1.png

![live-master-1.png](live-master-1.png)

### live-master-2.png

![live-master-2.png](live-master-2.png)

### live-master-default.png

![live-master-default.png](live-master-default.png)

### live-pr-1.png

![live-pr-1.png](live-pr-1.png)

### live-pr-2.png

![live-pr-2.png](live-pr-2.png)

### live-pr-default.png

![live-pr-default.png](live-pr-default.png)

