# PR #199: boldify with all four closers

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr199`. `wt-mt199` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 128 of 368 fail. PR: 900 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Incoming personal with `) > } ]` and `@i(ital)`: master leaves a stray `)` (`…ital) end`). The PR renders `…ital end` correctly.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Nothing specific.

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

