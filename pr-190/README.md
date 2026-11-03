# barnowl/barnowl PR #190 (djbclark `master-fixes`): test report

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
| 3 | b2e290e keys: Alt/Ctrl-Right forward, Left backward; drop alist | Word motion in the editor, and the `B` key | Typed a line, then sent ESC[1;3C / ESC[1;5C and the Left variants | **PASS under TERM=screen. NOT TESTABLE under xterm here (see human list)** | Right moved backward (or stayed at col 0) and Left moved forward. `B` gives "Unknown command 'alist'". | Right: col 9→14→20→28. Left: 21→15. `B` gives "'B' is not a valid key in this context." | `03-word-motion-TERM-screen-*.gif/png`, `03-word-motion-TERM-xterm-256color-PR-no-effect.gif`, `03-B-key-*.png` |
| 4 | 2e92487 logging: write each log file once; compat_casefold survives invalid UTF-8 | (a) A CC: line that repeats the sender must not cause a duplicate entry. (b) `compat_casefold` on invalid UTF-8. | Injected a personal with "CC: alice tester". Called casefold on "\xff\xfe" from perl. | **PASS** (local) | (a) Two identical entries in `alice`. (b) **SEGFAULT** (GLib-CRITICAL g_utf8_casefold). | (a) One entry. (b) Returns "" and BarnOwl keeps running. | `04-06-zlog-*.txt`, `04-06-injected-*.png`, `04-casefold-invalid-utf8-*.png` |
| 5 | bbcccae logging: register logging vars before ~/.barnowlconf, start flush timer | `set logging on` in ~/.barnowlconf; the flush-logs-interval default; deferred logs flushed by the timer | Local: `:show errors`, `:show variable`. **Live: logging was enabled only from .barnowlconf with a real self-sent zephyr. AFS test: in its own PAG (pagsh) on HOST1, logged to a scratch AFS dir, ran `unlog`, sent, ran `aklog`, then waited 75 s with flush-logs-interval=1 and no manual :flush-logs.** | **PASS** (local + live) | "Unknown variable 'logging'", logging stays off, and the live zlog dir stayed **empty**. flush-logs-interval = -1. | No error, logging on, live messages logged. flush-logs-interval = 60. AFS: `afs-2`, sent without tokens, was absent from the log, then appeared after `aklog`, written by the timer. | `05-*.png`, `pastebin/out/{base,pr}-zlog.txt`, `pastebin/out/afs.txt`, `pastebin/out/afs-*.png` |
| 6 | e77b160 Zephyr: log incoming personals to "all" | The `all` file gets incoming personals | Local: injected personals from alice and bob. **Live: a real self-sent `-c message -i test-pr190-pr djbclark`.** | **PASS** (local + live) | No `all` file for incoming messages. | `all` holds the incoming alice and bob entries. Live: `all` has the outgoing and the incoming copy. | `04-06-zlog-*.txt`, `pastebin/out/pr-zlog.txt` |

## Exercised against real infrastructure (HOST1)?
- **Real Zephyr `zwrite -m` through `zephyr_zwrite`: YES.** These were self-sends to djbclark with class test-pr190, instances c2-base/c2-pr. Commit 6 used class `message`, instance test-pr190-base/-pr, because the `personal` filter only matches class `message`.
- **Logging to a real AFS path: YES.** A scratch dir under the AFS home was used, and it was removed afterwards.
- **AFS token-expiry deferral and timer flush: YES, PR build only, with flush-logs-interval=1.** The unlog/aklog ran in a separate PAG created by pagsh. The tmux server for this test was started inside that PAG, so the live session's tokens were never touched. The 60-minute default was not waited out.

## Notes / findings
- The test request's example `zwrite -m hi bob` is wrong usage: `-m` swallows the rest of the line. It errors on both builds. Correct usage is `zwrite bob -m hi`.
- Commit 3: in xterm* terminfo, ncurses decodes ESC[1;3C/ESC[1;5C into kRIT3/kRIT5 keycodes, so the `M-[ 1 ; 3 C` bindings never match. **Under TERM=xterm-256color, Alt/Ctrl-arrows do nothing on base and on the PR.** The fix only takes effect where the raw sequence reaches BarnOwl (screen/tmux TERM). This may be a gap in the PR.
- Commit 4: invalid UTF-8 now casefolds to "". An empty filename edge case was not tested.
- Commit 5: `:show variable flush-logs-interval` still says "Default: -1" while the current value is 60. This is cosmetic.
- Live side effect: the commit-6 self-sends (class `message`) also reached Daniel's own running BarnOwl and were probably logged by it. This falls under the approved self-send rule.
- Facebook/Twitter "Unable to load module" messages in the screenshots come from Perl deps missing on the box. They are unrelated.
- Box changes: the apt sources were switched to mirror.csclub.uwaterloo.ca (deb.debian.org was failing through the proxy). Installed libperl-dev, zip, libzephyr-dev, glib/ncurses dev, valgrind and pyte (pip --user).

## HOST1 actions (exactly)
Copied the base and PR binaries and perl trees to `~/pr190-test`. Ran them in `tmux -L pr190test` and `tmux -L pr190afs` (inside pagsh) with HOME=~/pr190-test/home-{base,pr}. Subscribed those test clients to `test-pr190,*,%me%` and `message,test-pr190-<build>,%me%`. Self-sent 4 zephyrs per run to djbclark. There were 3 runs, because the first two had subscription and class problems. Afterwards removed `~/pr190-test` and the AFS scratch dir, and confirmed that both private tmux servers are gone.
The live `barnowl` tmux session, ~/.owl, ~/.zephyr.subs and ~/zlog were **not touched**: no backups were needed, and nothing was restarted. The live session was still present at the end.

## Needs a human / could not test
1. **Real xterm / macOS terminal Alt-Right/Ctrl-Right (commit 3).** In iTerm2/Terminal.app/xterm with TERM=xterm-256color, start the PR build, type `zwrite x`, then Ctrl-A, then Alt-Right a few times. Expected per the PR: moves forward one word. Observed here: no movement on either build (kRIT3 decode). Repeat inside tmux/screen.
2. **The 60-minute default flush (commit 5).** Run with logging on. Log to an AFS dir, `unlog`, receive a message, `aklog`, then wait more than 60 min without `:flush-logs`. Confirm the deferred entry is written.
3. **Real CC'd personal to several people (commit 4)** from another user, e.g. `zwrite -C djbclark someone`, and confirm each log file has exactly one entry.
4. **Real token expiry rather than `unlog`** (natural ticket/token lifetime end), if that matters.
5. Review screenshots in a real terminal font (the renderer is an approximation).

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

