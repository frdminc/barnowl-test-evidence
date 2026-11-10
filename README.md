# BarnOwl PR test evidence

Evidence produced against barnowl/barnowl master 1f65aee. Tests ran on a Debian trixie box, and for #190 also on a Debian host with real Zephyr/Kerberos/AFS. **Daniel has not reviewed this evidence yet.**

**Refreshed 2026-11-03 ~19:30 EST against the force-pushed PR heads** (files named `refresh-*` in each folder; older files are from the earlier heads and are kept for history). Daniel has not reviewed this evidence yet; nothing was posted by the test runs.

**Re-checked 2026-11-10 against the current PR heads** (after the 2026-11-04 ~04:17 EST force-push of #195-#200). `make check` logs at the exact current heads are the `refresh-v3-*` files; they were run on 2026-11-04 but not published until now. #196, #198, #199 and #200 changed only in test files since their screenshots. #195 and #197 changed code (`perl/lib/BarnOwl/Style/Default.pm`): #195 has a live before/after at the new head (`pr-195/v2-*`), #197's live DEL check and the #196/#197 integration screenshots were re-run on 2026-11-10 at the current heads (`refresh-v3-live-*`), so every row is now at the current PR head. Daniel has not reviewed this evidence yet.

| PR | Head tested | Verdict | Report |
|---|---|---|---|
| [#190](https://github.com/barnowl/barnowl/pull/190) | 619951d2 | PASS: `make check` 532/532. Alt/Ctrl-Right/Left word motion correct under TERM=xterm-256color and TERM=screen, command line and editwin (master: no effect under xterm-256color, reversed under screen). `:show variable flush-logs-interval` Current 60 / Default 60 (master -1/-1). 60-minute timer not waited out. | [pr-190](pr-190/README.md) |
| [#192](https://github.com/barnowl/barnowl/pull/192) | 4fc22cd1 | PASS: 550/550. master with the PR's tester.c fails 8. Emoji now width 2; accents, CJK and the emoji tested fill a 100-col pane without overflow | [pr-192](pr-192/README.md) |
| [#193](https://github.com/barnowl/barnowl/pull/193) | 4fbe72b6 | PASS: 701/701 at this head; live shown in pr-196 refresh | [pr-193](pr-193/README.md) |
| [#194](https://github.com/barnowl/barnowl/pull/194) | c4933392 | PASS (earlier evidence; head unchanged; in integration build) | [pr-194](pr-194/README.md) |
| [#195](https://github.com/barnowl/barnowl/pull/195) | 390b265d | PASS: `make check` 876/876 at this head (`refresh-v3-make-check-pr-390b265.log`, 2026-11-04 04:17 EST); live ZWSP before/after at this head in pr-195 `v2-*` | [pr-195](pr-195/README.md) |
| [#196](https://github.com/barnowl/barnowl/pull/196) | 3cc8b50 (on #193) | PASS: `make check` 929/929 at this head (`refresh-v3-make-check-pr-3cc8b50.log`). Live re-run 2026-11-10 at this head and on integ-v3 d9f33ca: `mallory@{x}^JFAKE LINE…` on one header line (`refresh-v3-live-*`) | [pr-196](pr-196/README.md) |
| [#197](https://github.com/barnowl/barnowl/pull/197) | 4529f34 (on #195 390b265) | PASS: `make check` 900/900 at this head (`refresh-v3-make-check-pr-4529f34.log`). Live re-run 2026-11-10 at this head and on integ-v3 d9f33ca: DEL shows `^?` in instance and body, zero-width/bidi still `\x{200b}`/`\x{202e}` (`refresh-v3-live-*`) | [pr-197](pr-197/README.md) |
| [#198](https://github.com/barnowl/barnowl/pull/198) | 7c7cf9a | PASS: `make check` 550/550 at this head (`refresh-v3-make-check-pr-7c7cf9a.log`). Change since 23f0324a is test-only (`t/style-basic.t`); screenshots still apply | [pr-198](pr-198/README.md) |
| [#199](https://github.com/barnowl/barnowl/pull/199) | 3ea1f4a | PASS: `make check` 900/900 at this head (`refresh-v3-make-check-pr-3ea1f4a.log`). Change since cd329953 is test-only (`t/style-boldify.t`); screenshots still apply | [pr-199](pr-199/README.md) |
| [#200](https://github.com/barnowl/barnowl/pull/200) | 9a0ee4c | PASS: `make check` 543/543 at this head (`refresh-v3-make-check-pr-9a0ee4c.log`). Change since 114413f4 is test-only (`t/moduleloader.t`); screenshots still apply | [pr-200](pr-200/README.md) |

## Integration branch (1f65aee2 + all 10 PR heads)
- Current heads (2026-11-04 force-push): `integ-v3` d9f33ca contains all 10 current PR heads (checked with `git merge-base --is-ancestor`), `make check` Files=13, Tests=1844, PASS (`integration/refresh-v3-make-check-integ-d9f33ca.log`, merge order in `integration/refresh-v3-merge-log.txt`). Integration screenshots from this build (2026-11-10): `pr-196/refresh-v3-live-integ-d9f33ca-*` and `pr-197/refresh-v3-live-integ-d9f33ca-*`.
- Re-done in this refresh: a fresh branch from 1f65aee2, merging the 10 fork branches with `git merge --no-edit`. All 10 merged with no conflicts (`integration/refresh-merge-log.txt`).
- `make check` on it: Files=13, Tests=1798, Result: PASS, 0 `not ok` (`integration/refresh-make-check-integ.log`). The same build was used for the integ screenshots in pr-196 and pr-197.
- The older `make-check-integ.log`, `pairwise-196.txt` and `pr196-conflict.diff` are from the earlier heads and are obsolete.

## Verified / not verified
- Verified here: all of the above, with synthetic input in a private tmux only (no Zephyr server, no real subscriptions, no live sessions).
- Terminal.app: width pass verified by a screenshot from Daniel's Mac. iTerm2 and Ghostty: **not checked**.
- **NOT tested** (Daniel accepted these as unverified): natural Kerberos/AFS token expiry, and a real multi-user CC'd Zephyr. The 60-minute default flush timer was not waited out in this refresh.
- Renderer: `tools/shot2.py` draws CJK and emoji glyphs (Noto fonts), but column widths come from tmux/pyte, not from a real terminal emulator.
