# BarnOwl PR test evidence

Evidence produced against barnowl/barnowl master 1f65aee. Tests ran on a Debian trixie box, and for #190 also on a Debian host with real Zephyr/Kerberos/AFS. **Daniel has not reviewed this evidence yet.**

**Refreshed 2026-11-03 ~19:30 EST against the force-pushed PR heads** (files named `refresh-*` in each folder; older files are from the earlier heads and are kept for history). Daniel has not reviewed this evidence yet; nothing was posted by the test runs.

| PR | Head tested | Verdict | Report |
|---|---|---|---|
| [#190](https://github.com/barnowl/barnowl/pull/190) | 619951d2 | PASS: `make check` 532/532. Alt/Ctrl-Right/Left word motion correct under TERM=xterm-256color and TERM=screen, command line and editwin (master: no effect under xterm-256color, reversed under screen). `:show variable flush-logs-interval` Current 60 / Default 60 (master -1/-1). 60-minute timer not waited out. | [pr-190](pr-190/README.md) |
| [#192](https://github.com/barnowl/barnowl/pull/192) | 4fc22cd1 | PASS: 550/550. master with the PR's tester.c fails 8. Emoji now width 2; accents, CJK and the emoji tested fill a 100-col pane without overflow | [pr-192](pr-192/README.md) |
| [#193](https://github.com/barnowl/barnowl/pull/193) | 4fbe72b6 | PASS: 701/701 at this head; live shown in pr-196 refresh | [pr-193](pr-193/README.md) |
| [#194](https://github.com/barnowl/barnowl/pull/194) | c4933392 | PASS (earlier evidence; head unchanged; in integration build) | [pr-194](pr-194/README.md) |
| [#195](https://github.com/barnowl/barnowl/pull/195) | b530262f | PASS: 856/856 at this head; live shown in pr-197 refresh | [pr-195](pr-195/README.md) |
| [#196](https://github.com/barnowl/barnowl/pull/196) | b4ac78f5 (on #193) | PASS: 913/913. ^J and @-escaping both apply | [pr-196](pr-196/README.md) |
| [#197](https://github.com/barnowl/barnowl/pull/197) | cf875d27 (on #195) | PASS: 880/880 incl. #195 test 302 expecting ^? | [pr-197](pr-197/README.md) |
| [#198](https://github.com/barnowl/barnowl/pull/198) | 23f0324a | PASS (earlier evidence; in integration build) | [pr-198](pr-198/README.md) |
| [#199](https://github.com/barnowl/barnowl/pull/199) | cd329953 | PASS (earlier evidence; in integration build) | [pr-199](pr-199/README.md) |
| [#200](https://github.com/barnowl/barnowl/pull/200) | 114413f4 | PASS (earlier evidence; in integration build) | [pr-200](pr-200/README.md) |

## Integration branch (1f65aee2 + all 10 PR heads)
- Re-done in this refresh: a fresh branch from 1f65aee2, merging the 10 fork branches with `git merge --no-edit`. All 10 merged with no conflicts (`integration/refresh-merge-log.txt`).
- `make check` on it: Files=13, Tests=1798, Result: PASS, 0 `not ok` (`integration/refresh-make-check-integ.log`). The same build was used for the integ screenshots in pr-196 and pr-197.
- The older `make-check-integ.log`, `pairwise-196.txt` and `pr196-conflict.diff` are from the earlier heads and are obsolete.

## Verified / not verified
- Verified here: all of the above, with synthetic input in a private tmux only (no Zephyr server, no real subscriptions, no live sessions).
- Terminal.app: width pass verified by a screenshot from Daniel's Mac. iTerm2 and Ghostty: **not checked**.
- **NOT tested** (Daniel accepted these as unverified): natural Kerberos/AFS token expiry, and a real multi-user CC'd Zephyr. The 60-minute default flush timer was not waited out in this refresh.
- Renderer: `tools/shot2.py` draws CJK and emoji glyphs (Noto fonts), but column widths come from tmux/pyte, not from a real terminal emulator.
