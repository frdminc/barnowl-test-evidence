# #190: 60-minute default flush, real-time run (2026-11-03, EST)

Build: PR head 619951d2 (flush default 60), TERM=screen, private tmux, scratch HOME, `-n` (no Zephyr), no `:flush-logs` issued.

- 18:37:14 barnowl started (timestamps from `timeline.txt`). 18:37:27-18:38:12 three messages injected while the log dir was unwritable; write permission restored 18:38:15.
- 19:32:18 (~55 min): no log lines on disk (`04-check-55min.txt`).
- 19:45:16 (~68 min): still no log lines (`06-final-check.txt`, `poll.log`).
- 19:46:56: `people/alice` and `people/all` written with all three messages (`zlog-alice-after-flush.txt`, `zlog-mtime.txt`).

Result: the default timer flushed the deferred logs on its own, about 70 minutes after startup, not at exactly 60. Cause of the extra ~10 minutes not investigated.
