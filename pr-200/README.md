# PR #200: Load PAR only when a .par exists

**Verdict: PASS.** Not reviewed by Daniel; nothing posted.

The branch is a single commit on master 1f65aee. It was built and checked in `wt-pr200`. `wt-mt200` is master with only the PR's test files checked out.

## Own tests, master vs PR
master+PR t/moduleloader.t: 2 of 8 fail. PR: 540 PASS.
Logs: `make-check-master-with-pr-tests.log`, `make-check-pr.log`.

## Live check (scratch HOME, fake injected zephyrs, `tmux -L pr190test`)
Under bwrap with read-only /tmp, PAR_TMPDIR=/nonexistent/par and TMPDIR=/nonexistent/tmp. **Master:** "Can't load BarnOwl::ModuleLoader, loadable module support disabled", the unpacked `~/.owl/modules/Goose` `:goose` is an "Unknown command", and so is `Duck.par`. **PR:** `:goose` prints HONK. `Duck.par` fails once with "Unable to load PAR, so no .par module loads". Without the sandbox, both builds load Goose and Duck.par (QUACK). See `par-matrix.txt` and `*-par.png`.
Evidence: `compare-*.png` (top: master, bottom: PR), `live-*.png`, raw `*.ansi`.

## Needs a human / could not test
- A real Landlock sandbox (kerberos-jail) on HOST1 was not tried. bwrap with read-only /tmp was used instead.

## Screenshots

### master-errors.png

![master-errors.png](master-errors.png)

### master-goose.png

![master-goose.png](master-goose.png)

### master-nosandbox-par.png

![master-nosandbox-par.png](master-nosandbox-par.png)

### master-sandbox-par.png

![master-sandbox-par.png](master-sandbox-par.png)

### pr-errors.png

![pr-errors.png](pr-errors.png)

### pr-goose.png

![pr-goose.png](pr-goose.png)

### pr-nosandbox-par.png

![pr-nosandbox-par.png](pr-nosandbox-par.png)

### pr-sandbox-par.png

![pr-sandbox-par.png](pr-sandbox-par.png)

