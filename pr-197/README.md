# PR #197: DEL shown as ^?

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

