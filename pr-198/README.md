# PR #198: basic style inherits default

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr198`. `wt-mt198` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 1/1 fails (cannot format_message). PR: 543 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
`:view -s basic`: master shows `<unformatted message>` plus the error "Can't locate object method format_message". The PR renders normally.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Nothing specific.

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

