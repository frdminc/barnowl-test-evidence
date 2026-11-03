# BarnOwl PR test evidence

Evidence produced on 2026-11-03 against barnowl/barnowl master 1f65aee. Tests ran on a Debian trixie box, and for #190 also on a Debian host with real Zephyr/Kerberos/AFS. **Daniel has not reviewed this evidence yet.**

| PR | Verdict | Report |
|---|---|---|
| [#190](https://github.com/barnowl/barnowl/pull/190) | PASS on all 6 commits (commit 3 effective only when the raw ESC[1;3C reaches BarnOwl; no effect under TERM=xterm*). | [pr-190](pr-190/README.md) |
| [#192](https://github.com/barnowl/barnowl/pull/192) | PARTIAL: accents and CJK fixed; emoji lines now overflow the screen (wcwidth.c counts U+1F600 as 1 column) | [pr-192](pr-192/README.md) |
| [#193](https://github.com/barnowl/barnowl/pull/193) | PASS: Escape @ in header fields; safe bold delimiter | [pr-193](pr-193/README.md) |
| [#194](https://github.com/barnowl/barnowl/pull/194) | PASS: wrap_long_lines (off by default) | [pr-194](pr-194/README.md) |
| [#195](https://github.com/barnowl/barnowl/pull/195) | PASS (with an integration conflict, see #197): bidi/tag/zero-width shown as \x{...} | [pr-195](pr-195/README.md) |
| [#196](https://github.com/barnowl/barnowl/pull/196) | PASS (conflicts with #193): Newline in header fields shown as ^J | [pr-196](pr-196/README.md) |
| [#197](https://github.com/barnowl/barnowl/pull/197) | PASS (integration interaction with #195): DEL shown as ^? | [pr-197](pr-197/README.md) |
| [#198](https://github.com/barnowl/barnowl/pull/198) | PASS: basic style inherits default | [pr-198](pr-198/README.md) |
| [#199](https://github.com/barnowl/barnowl/pull/199) | PASS: boldify with all four closers | [pr-199](pr-199/README.md) |
| [#200](https://github.com/barnowl/barnowl/pull/200) | PASS: Load PAR only when a .par exists | [pr-200](pr-200/README.md) |

## Integration branch (local `integ` = 1f65aee + #190 + #192..#200)
- All merged cleanly **except #196**, which conflicts with #193 in Style/Default.pm and Style/OneLine.pm (`integration/pairwise-196.txt`, `integration/pr196-conflict.diff`). #196 was left out of the build.
- `make check` on integ (without #196): **FAIL**, 1 of 1580: `t/BarnOwl_Style_Humanize.t` (#195) test 302 `delete, oneline` expected `a@b(\x{7f})b` and got `a@b(^?)b`, because #197 changes DEL. A semantic conflict between #195 and #197 (`integration/make-check-integ.log`).

