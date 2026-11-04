. /workspace/flush60-evidence/run.sh
start=$(date +%s)  # 18:38:xx
first=""
while :; do
  now=$(TZ=America/New_York date '+%T')
  n=$(cat $H/zlog/people/* $H/zlog/all 2>/dev/null | grep -c "flush60 msg")
  echo "$now files=$(ls $H/zlog/people | tr '\n' ' ') lines=$n" >> $E/poll.log
  if [ "$now" \> "19:32:00" ] && [ ! -f $E/04-check-55min.txt ]; then
    { echo "$(ts) ~55min check"; ls -la $H/zlog $H/zlog/people; grep -r "flush60" $H/zlog || echo "NO deferred lines on disk"; } > $E/04-check-55min.txt
    $T capture-pane -t f60 -p > $E/04-tmux-55min.txt; fi
  if [ "$n" -gt 0 ] && [ -z "$first" ]; then first=1
    { echo "$(ts) first poll with flushed lines"; ls -laR --time-style=full-iso $H/zlog; grep -r "" $H/zlog; } > $E/05-first-flushed.txt
    $T capture-pane -t f60 -p > $E/05-tmux-flushed.txt; fi
  if [ "$now" \> "19:42:00" ]; then
    { echo "$(ts) final check"; ls -laR --time-style=full-iso $H/zlog; grep -r "" $H/zlog; } > $E/06-final-check.txt
    $T capture-pane -t f60 -p -e > $E/06-tmux-final.ansi; $T capture-pane -t f60 -p > $E/06-tmux-final.txt; echo DONE; exit; fi
  sleep 20
done
