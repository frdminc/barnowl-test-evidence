# PR #193: Escape @ in header fields; safe bold delimiter

**Refresh at PR head 4fbe72b6 (2026-11-03 ~19:30 EST):** make check Files=6, Tests=701, PASS (`refresh-make-check-pr-4fbe72b6.log`). Live before/after at this head, with the dependent PR and the integration build, is in [../pr-196](../pr-196/README.md).

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr193`. `wt-mt193` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 112 of 162 fail (then dies), which matches the claimed 112. PR: 701 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Instance `@b(x`: master bolds the rest of the header, the PR shows it literally. Class `@color(red)red`: master shows the header red, the PR shows it literally. Sender `d}ave` personal: OK on both. `eve@EXAMPLE.ORG` shows as written. Oneline style checked too (`compare-1.png`).
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Conflicts textually with #196 (see integration).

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

