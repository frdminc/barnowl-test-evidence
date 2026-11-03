# PR #196: Newline in header fields shown as ^J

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

