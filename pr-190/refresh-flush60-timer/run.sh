T="tmux -L flush60test"; H=/tmp/flush60home; E=/workspace/flush60-evidence; WT=/workspace/w/wt-flush60
ts(){ TZ=America/New_York date '+%F %T %Z'; }
cmd(){ $T send-keys -t f60 : ; sleep 0.3; $T send-keys -t f60 -l "$1"; $T send-keys -t f60 Enter; sleep ${2:-1}; }
inj(){ cmd "perl BarnOwl::queue_message(BarnOwl::Message->new(type=>'zephyr', class=>'message', instance=>'personal', opcode=>'', zsig=>'t', auth=>'YES', login=>'none', time=>scalar(localtime), hostname=>'h.example.org', direction=>'in', private=>1, sender=>'alice', recipient=>'tester', body=>'flush60 msg $1')); 1" 2; echo "$(ts) injected msg $1" >> $E/timeline.txt; }
