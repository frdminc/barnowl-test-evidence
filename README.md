# BarnOwl PR test evidence

Evidence produced against barnowl/barnowl master 1f65aee. Tests ran on a Debian trixie box, and for #190 also on a Debian host with real Zephyr/Kerberos/AFS. **Daniel has not reviewed this evidence yet.**

| PR | Verdict | Report |
|---|---|---|
| [#190](https://github.com/barnowl/barnowl/pull/190) | PASS on all 6 commits individually on master and cumulatively. Extended curses keys (kRIT3/5, kLFT3/5) bound via key_defined under TERM=xterm-256color; flush-logs-interval default 60 fixed. | [pr-190](pr-190/README.md) |
| [#192](https://github.com/barnowl/barnowl/pull/192) | PASS: accents and CJK fixed; emoji widths (Unicode 9+ wide ranges in wcwidth.c) fixed and verified with 22 emoji pairs wrapping at 100 cols without overflow | [pr-192](pr-192/README.md) |
| [#193](https://github.com/barnowl/barnowl/pull/193) | PASS: Escape @ in header fields; safe bold delimiter | [pr-193](pr-193/README.md) |
| [#194](https://github.com/barnowl/barnowl/pull/194) | PASS: wrap_long_lines (off by default) | [pr-194](pr-194/README.md) |
| [#195](https://github.com/barnowl/barnowl/pull/195) | PASS: bidi/tag/zero-width shown as \x{...} | [pr-195](pr-195/README.md) |
| [#196](https://github.com/barnowl/barnowl/pull/196) | PASS: Newlines in header fields shown as ^J (rebased cleanly on #193) | [pr-196](pr-196/README.md) |
| [#197](https://github.com/barnowl/barnowl/pull/197) | PASS: DEL shown as ^? (rebased cleanly on #195, test 302 expectation updated) | [pr-197](pr-197/README.md) |
| [#198](https://github.com/barnowl/barnowl/pull/198) | PASS: basic style inherits default | [pr-198](pr-198/README.md) |
| [#199](https://github.com/barnowl/barnowl/pull/199) | PASS: boldify with all four closers | [pr-199](pr-199/README.md) |
| [#200](https://github.com/barnowl/barnowl/pull/200) | PASS: Load PAR only when a .par exists | [pr-200](pr-200/README.md) |

## Integration branch (local `integ` = 1f65aee + #190 + #192..#200)
- All 10 PRs merge cleanly with ZERO conflicts (`integration/merge-log.txt`).
- `make check` on integ: **PASS** across all 13 test suites (1,798 tests, 0 failures; `integration/make-check-integ.log`).
