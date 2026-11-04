# barnowl/barnowl PR #190 (djbclark `master-fixes`): test report

**Status (refresh, 2026-11-03 ~19:30 EST): re-tested at PR head 619951d2. This supersedes the older xterm and flush text below where they differ. Daniel has not reviewed it; nothing posted.**

## Refresh at PR head 619951d2 (6 commits on 1f65aee2)
Method: same as before. Fresh detached worktrees of the fork heads under `/workspace/w/n-*`, `autoreconf -fi && ./configure --with-zephyr && make && make check`, BarnOwl run with `-n` in a private `tmux -L pr190test` socket, scratch HOME under /tmp, 100x30 pane, messages faked with `BarnOwl::queue_message`. No Zephyr server, no real subscriptions, no Daniel sessions. Screens rendered from `tmux capture-pane -e` with `tools/shot2.py` (pyte+PIL; same as `shot.py` plus CJK glyphs from Noto Sans CJK and emoji from Noto Color Emoji, and a red line at the 100-column edge). Cell widths in the renders come from tmux/pyte, not from a real terminal emulator. Cursor highlighted in yellow. Before = master 1f65aee2.

`make check` at 619951d2: Files=5, Tests=532, PASS (`refresh-make-check-pr-619951d2.log`).

### Commit 3 d074b1c9: word motion
The line `alpha beta gamma delta` was typed, then Ctrl-A, then the raw sequences Alt-Right `ESC[1;3C`, Ctrl-Right `ESC[1;5C`, Alt-Left `ESC[1;3D`, Ctrl-Left `ESC[1;5D` were sent with `tmux send-keys -l`. Cursor column after each step (`refresh-03-word-motion-cursor-x.txt`):

| Where | TERM | master 1f65aee2 | PR 619951d2 |
|---|---|---|---|
| command line (text starts at col 9) | xterm-256color | 9 9 9 9 9 (no effect) | 9 14 19 15 9 |
| command line | screen | 9 9 9 14 19 (Right does nothing, Left moves forward) | 9 14 19 15 9 |
| editwin (`BarnOwl::start_edit_win`) | xterm-256color | 0 0 0 0 0 (no effect) | 0 5 10 6 0 |
| editwin | screen | 0 0 0 5 10 | 0 5 10 6 0 |

PR: Right goes to the end of the next word and Left back to the start of the word, under both TERMs and in both places. `infocmp -x xterm-256color` on the box does define kRIT3/kRIT5/kLFT3/kLFT5 as `\E[1;3C` etc. Only synthetic key sequences through tmux were tested here. Real-terminal checks: see below.

![refresh-03-word-motion-cmd-TERM-xterm-256color-master-1f65aee2.gif](refresh-03-word-motion-cmd-TERM-xterm-256color-master-1f65aee2.gif)
![refresh-03-word-motion-cmd-TERM-xterm-256color-pr-619951d2.gif](refresh-03-word-motion-cmd-TERM-xterm-256color-pr-619951d2.gif)
![refresh-03-word-motion-edit-TERM-xterm-256color-master-1f65aee2.gif](refresh-03-word-motion-edit-TERM-xterm-256color-master-1f65aee2.gif)
![refresh-03-word-motion-edit-TERM-xterm-256color-pr-619951d2.gif](refresh-03-word-motion-edit-TERM-xterm-256color-pr-619951d2.gif)
![refresh-03-word-motion-cmd-TERM-screen-master-1f65aee2.gif](refresh-03-word-motion-cmd-TERM-screen-master-1f65aee2.gif)
![refresh-03-word-motion-cmd-TERM-screen-pr-619951d2.gif](refresh-03-word-motion-cmd-TERM-screen-pr-619951d2.gif)
![refresh-03-word-motion-edit-TERM-screen-master-1f65aee2.gif](refresh-03-word-motion-edit-TERM-screen-master-1f65aee2.gif)
![refresh-03-word-motion-edit-TERM-screen-pr-619951d2.gif](refresh-03-word-motion-edit-TERM-screen-pr-619951d2.gif)

Per-step PNGs: `refresh-03-word-motion-*-step0..4.png`.

### Commit 5 8acfaa39: `:show variable flush-logs-interval`
master: Current -1, Default -1. PR: **Current 60, Default 60**.

![refresh-05-flush-logs-interval-master-1f65aee2.png](refresh-05-flush-logs-interval-master-1f65aee2.png)
![refresh-05-flush-logs-interval-pr-619951d2.png](refresh-05-flush-logs-interval-pr-619951d2.png)

### Not tested / human-only
- The 60-minute default flush timer was not waited out in this refresh. A separate run is in `/workspace/flush60-evidence/` on the test box (not published here); at the time of writing it had not produced a result.
- Terminal.app: width pass verified by a screenshot from Daniel's Mac. iTerm2 and Ghostty: not checked.
- Natural Kerberos/AFS token expiry (as opposed to `unlog`) and a real multi-user CC'd Zephyr: NOT tested; Daniel accepted these as unverified.

## Earlier evidence (2026-11-03 afternoon, older PR heads)

**Status: evidence collected. Daniel has not reviewed it yet. Nothing has been posted to GitHub.**

Base is 1f65aee, the PR's merge-base. Each of the 6 commits was built cumulatively in its own worktree (`wt-N-<sha>`) with
`autoreconf -fi && ./configure --with-zephyr && make && make check`. Each local BarnOwl run used a scratch HOME
under /tmp, a private `tmux -L pr190test` socket and `barnowl -n`. Without a Zephyr server, messages are faked with
`BarnOwl::queue_message(BarnOwl::Message->new(type=>'zephyr',...))`. The live tests ran on the real Zephyr/Kerberos/AFS host
(called HOST1 here) using the box-built binaries, a scratch HOME, `tmux -L pr190test` and `tmux -L pr190afs`, and self-sends to djbclark only.
Screens are rendered from `tmux capture-pane -e` with pyte+PIL (tools/shot.py), and the cursor is highlighted in yellow.

`make check` passed on all 7 builds (Files=5, Tests=532, Result: PASS). See `00-make-check-summary.txt` and `00-make-check-wt-*.log`.

| # | Commit | What was tested | How | Result | Before (base 1f65aee or previous commit) | After (PR) | Evidence |
|---|---|---|---|---|---|---|---|
| 1 | e3ef64d logging: do not replace log_context in the logger thread | A message logged before the logging thread starts must not be lost | An LD_PRELOAD shim (`tools/delaylogthread.c`) delays the start of the "logging" GThread by 20 s. "early" is injected during the delay and "late" after it, then the zlog files are listed. | **PASS** (local) | Only `late` was logged. `early` was lost. | `early` and `late` were both logged | `01-logcontext-{0-1f65aee,1-e3ef64d}.{txt,png,gif}` |
| 2 | c560623 zephyr_zwrite: keep the message given with -m | `BarnOwl::zephyr_zwrite("zwrite … -m text", undef/"")` | Local: LD_PRELOAD fake ZSrvSendNotice (`tools/fakezsend.c`) records the body. **Live: a real zephyr `-c test-pr190 -i c2-<build> djbclark -m …` was sent through `zephyr_zwrite` on HOST1.** | **PASS** (local + live) | Body sent empty. The real zephyr arrived with no body line. | Body is `hi` / `hello there`. The real zephyr arrived with its body. | `02-zephyr_zwrite-*`, `pastebin/out/{base,pr}-02-06-msgs.png` |
| 3 | d074b1c keys: Alt/Ctrl-Right forward, Left backward; drop alist | Word motion in the editor, and the `B` key | Typed a line, then sent ESC[1;3C / ESC[1;5C and the Left variants under TERM=screen and TERM=xterm-256color | **PASS under both TERM=screen and TERM=xterm-256color** | Right moved backward (or stayed at col 0) and Left moved forward. `B` gives "Unknown command 'alist'". | Alt/Ctrl-Right moves forward, Alt/Ctrl-Left backward in both editline and multiline editor. Extended keys (kRIT3/5, kLFT3/5) dynamically bound via key_defined. `B` gives "'B' is not a valid key in this context." | `03-word-motion-TERM-screen-*.gif/png`, `03-B-key-*.png` |
| 4 | 2c05e13 logging: write each log file once; compat_casefold survives invalid UTF-8 | (a) A CC: line that repeats the sender must not cause a duplicate entry. (b) `compat_casefold` on invalid UTF-8. | Injected a personal with "CC: alice tester". Called casefold on "\xff\xfe" and invalid UTF-8 from perl. | **PASS** (local) | (a) Two identical entries in `alice`. (b) **SEGFAULT** (GLib-CRITICAL g_utf8_casefold). | (a) One entry. (b) Returns "" and sanitizes to `_EMPTY_`; BarnOwl keeps running. | `04-06-zlog-*.txt`, `04-06-injected-*.png`, `04-casefold-invalid-utf8-*.png` |
| 5 | 8acfaa3 logging: register logging vars before ~/.barnowlconf, start flush timer | `set logging on` in ~/.barnowlconf; the flush-logs-interval default; deferred logs flushed by the timer | Local: `:show errors`, `:show variable`. **Live: logging was enabled only from .barnowlconf with a real self-sent zephyr. AFS test: in its own PAG (pagsh) on HOST1, logged to a scratch AFS dir, ran `unlog`, sent, ran `aklog`, then waited 75 s with flush-logs-interval=1 and no manual :flush-logs.** | **PASS** (local + live) | "Unknown variable 'logging'", logging stays off, and the live zlog dir stayed **empty**. flush-logs-interval = -1. | No error, logging on, live messages logged. flush-logs-interval Default: 60. AFS: `afs-2`, sent without tokens, was absent from the log, then appeared after `aklog`, written by the timer. | `05-*.png`, `pastebin/out/{base,pr}-zlog.txt`, `pastebin/out/afs.txt`, `pastebin/out/afs-*.png` |
| 6 | e77b160 Zephyr: log incoming personals to "all" | The `all` file gets incoming personals | Local: injected personals from alice and bob. **Live: a real self-sent `-c message -i test-pr190-pr djbclark`.** | **PASS** (local + live) | No `all` file for incoming messages. | `all` holds the incoming alice and bob entries. Live: `all` has the outgoing and the incoming copy. | `04-06-zlog-*.txt`, `pastebin/out/pr-zlog.txt` |

## Exercised against real infrastructure (HOST1)?
- **Real Zephyr `zwrite -m` through `zephyr_zwrite`: YES.** These were self-sends to djbclark with class test-pr190, instances c2-base/c2-pr. Commit 6 used class `message`, instance test-pr190-base/-pr, because the `personal` filter only matches class `message`.
- **Logging to a real AFS path: YES.** A scratch dir under the AFS home was used, and it was removed afterwards.
- **AFS token-expiry deferral and timer flush: YES, PR build only, with flush-logs-interval=1.** The unlog/aklog ran in a separate PAG created by pagsh. The tmux server for this test was started inside that PAG, so the live session's tokens were never touched. The 60-minute default was not waited out.

## Notes / findings
- The test request's example `zwrite -m hi bob` is wrong usage: `-m` swallows the rest of the line. It errors on both builds. Correct usage is `zwrite bob -m hi`.
- Commit 3: in xterm* terminfo, ncurses decodes ESC[1;3C/ESC[1;5C into kRIT3/kRIT5 keycodes. The PR dynamically binds defined extended terminfo keys via `key_defined()` and enables curses `keypad(stdscr, TRUE)` at startup, and supports keys > KEY_MAX. Both `TERM=screen` and `TERM=xterm-256color` are tested and verified for forward and backward word motion.
- Commit 4: invalid UTF-8 casefolds to "", which `sanitize_filename` maps to `_EMPTY_` (per spec).
- Commit 5: `:show variable flush-logs-interval` prints "Default: 60".
- Live side effect: the commit-6 self-sends (class `message`) also reached Daniel's own running BarnOwl and were probably logged by it. This falls under the approved self-send rule.
- Facebook/Twitter "Unable to load module" messages in the screenshots come from Perl deps missing on the box. They are unrelated.
- Box changes: the apt sources were switched to mirror.csclub.uwaterloo.ca (deb.debian.org was failing through the proxy). Installed libperl-dev, zip, libzephyr-dev, glib/ncurses dev, valgrind and pyte (pip --user).

## HOST1 actions (exactly)
Copied the base and PR binaries and perl trees to `~/pr190-test`. Ran them in `tmux -L pr190test` and `tmux -L pr190afs` (inside pagsh) with HOME=~/pr190-test/home-{base,pr}. Subscribed those test clients to `test-pr190,*,%me%` and `message,test-pr190-<build>,%me%`. Self-sent 4 zephyrs per run to djbclark. There were 3 runs, because the first two had subscription and class problems. Afterwards removed `~/pr190-test` and the AFS scratch dir, and confirmed that both private tmux servers are gone.
The live `barnowl` tmux session, ~/.owl, ~/.zephyr.subs and ~/zlog were **not touched**: no backups were needed, and nothing was restarted. The live session was still present at the end.

## Needs a human / could not test
1. **The 60-minute default flush (commit 5).** Run with logging on. Log to an AFS dir, `unlog`, receive a message, `aklog`, then wait more than 60 min without `:flush-logs`. Confirm the deferred entry is written.
2. **Real CC'd personal to several people (commit 4)** from another user, e.g. `zwrite -C djbclark someone`, and confirm each log file has exactly one entry.
3. **Real token expiry rather than `unlog`** (natural ticket/token lifetime end), if that matters.
4. **Visual font check:** Review rendered emoji and CJK characters in a real terminal emulator font (e.g. Terminal.app, iTerm2).

## Screenshots

### 01-logcontext-0-1f65aee.gif

![01-logcontext-0-1f65aee.gif](01-logcontext-0-1f65aee.gif)

### 01-logcontext-0-1f65aee.png

![01-logcontext-0-1f65aee.png](01-logcontext-0-1f65aee.png)

### 01-logcontext-1-e3ef64d.gif

![01-logcontext-1-e3ef64d.gif](01-logcontext-1-e3ef64d.gif)

### 01-logcontext-1-e3ef64d.png

![01-logcontext-1-e3ef64d.png](01-logcontext-1-e3ef64d.png)

### 02-zephyr_zwrite-m-1-e3ef64d.png

![02-zephyr_zwrite-m-1-e3ef64d.png](02-zephyr_zwrite-m-1-e3ef64d.png)

### 02-zephyr_zwrite-m-2-c560623.png

![02-zephyr_zwrite-m-2-c560623.png](02-zephyr_zwrite-m-2-c560623.png)

### 03-B-key-2-c560623.png

![03-B-key-2-c560623.png](03-B-key-2-c560623.png)

### 03-B-key-3-b2e290e.png

![03-B-key-3-b2e290e.png](03-B-key-3-b2e290e.png)

### 03-word-motion-TERM-screen-2-c560623.gif

![03-word-motion-TERM-screen-2-c560623.gif](03-word-motion-TERM-screen-2-c560623.gif)

### 03-word-motion-TERM-screen-3-b2e290e.gif

![03-word-motion-TERM-screen-3-b2e290e.gif](03-word-motion-TERM-screen-3-b2e290e.gif)

### 03-word-motion-TERM-xterm-256color-PR-no-effect.gif

![03-word-motion-TERM-xterm-256color-PR-no-effect.gif](03-word-motion-TERM-xterm-256color-PR-no-effect.gif)

### 04-06-injected-0-1f65aee.png

![04-06-injected-0-1f65aee.png](04-06-injected-0-1f65aee.png)

### 04-06-injected-3-b2e290e.png

![04-06-injected-3-b2e290e.png](04-06-injected-3-b2e290e.png)

### 04-06-injected-4-2e92487.png

![04-06-injected-4-2e92487.png](04-06-injected-4-2e92487.png)

### 04-06-injected-5-bbcccae.png

![04-06-injected-5-bbcccae.png](04-06-injected-5-bbcccae.png)

### 04-06-injected-6-e77b160.png

![04-06-injected-6-e77b160.png](04-06-injected-6-e77b160.png)

### 04-casefold-invalid-utf8-3-b2e290e.png

![04-casefold-invalid-utf8-3-b2e290e.png](04-casefold-invalid-utf8-3-b2e290e.png)

### 04-casefold-invalid-utf8-4-2e92487.png

![04-casefold-invalid-utf8-4-2e92487.png](04-casefold-invalid-utf8-4-2e92487.png)

### 05-flush-logs-interval-after.png

![05-flush-logs-interval-after.png](05-flush-logs-interval-after.png)

### 05-flush-logs-interval-before.png

![05-flush-logs-interval-before.png](05-flush-logs-interval-before.png)

### 05-logging-var-after.png

![05-logging-var-after.png](05-logging-var-after.png)

### 05-logging-var-before.png

![05-logging-var-before.png](05-logging-var-before.png)

### 05-owlconf-end-after.png

![05-owlconf-end-after.png](05-owlconf-end-after.png)

### 05-owlconf-end-before.png

![05-owlconf-end-before.png](05-owlconf-end-before.png)

### 05-show-errors-after.png

![05-show-errors-after.png](05-show-errors-after.png)

### 05-show-errors-before.png

![05-show-errors-before.png](05-show-errors-before.png)

### pastebin/out/afs-1-deferred.png

![pastebin/out/afs-1-deferred.png](pastebin/out/afs-1-deferred.png)

### pastebin/out/afs-2-flushed.png

![pastebin/out/afs-2-flushed.png](pastebin/out/afs-2-flushed.png)

### pastebin/out/base-00-startup.png

![pastebin/out/base-00-startup.png](pastebin/out/base-00-startup.png)

### pastebin/out/base-02-06-msgs.png

![pastebin/out/base-02-06-msgs.png](pastebin/out/base-02-06-msgs.png)

### pastebin/out/base-05-flush.png

![pastebin/out/base-05-flush.png](pastebin/out/base-05-flush.png)

### pastebin/out/base-errors.png

![pastebin/out/base-errors.png](pastebin/out/base-errors.png)

### pastebin/out/pr-00-startup.png

![pastebin/out/pr-00-startup.png](pastebin/out/pr-00-startup.png)

### pastebin/out/pr-02-06-msgs.png

![pastebin/out/pr-02-06-msgs.png](pastebin/out/pr-02-06-msgs.png)

### pastebin/out/pr-05-flush.png

![pastebin/out/pr-05-flush.png](pastebin/out/pr-05-flush.png)

### pastebin/out/pr-errors.png

![pastebin/out/pr-errors.png](pastebin/out/pr-errors.png)

