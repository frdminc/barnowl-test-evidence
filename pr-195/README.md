# PR #195: bidi/tag/zero-width shown as \x{...}

**Refresh at PR head b530262f (2026-11-03 ~19:30 EST):** make check Files=6, Tests=856, PASS (`refresh-make-check-pr-b530262f.log`). Live before/after at this head, with the dependent PR and the integration build, is in [../pr-197](../pr-197/README.md).

**Verdict: PASS (with an integration conflict, see #197).** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr195`. `wt-mt195` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR test: 154 of 324 fail. PR: 856 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Instance with U+202E, sender with ZWSP, tag chars, WJ: master shows them invisibly (the header text is visibly mangled). The PR shows highlighted `\x{202e}`, `\x{200b}`, `\x{e0041}`, `\x{2060}`. Oneline checked too.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- Its test expects DEL in oneline as `\x{7f}`. **When merged with #197 that assertion fails (got `^?`).** One of the two tests must change.
- Human: check real RTL (Hebrew/Arabic) and Khmer text, which the PR body says are affected by the ZWSP.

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

