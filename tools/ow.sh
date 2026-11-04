# helpers: source me. ow_start <wt> <name> [extra args]; ow_keys ...; ow_cap <file>
T="tmux -L pr190test"
ow_start(){ WT=/workspace/w/$1; N=$2; shift 2; H=/tmp/pr190home/$N; mkdir -p $H; $T kill-session -t $N 2>/dev/null
 $T new-session -d -s $N -x 100 -y 30 "env -i HOME=$H USER=tester LOGNAME=tester TERM=${OWTERM:-xterm-256color} NCURSES_NO_UTF8_ACS=1 LANG=C.UTF-8 PATH=/usr/bin:/bin $OWEXTRA BARNOWL_DATA_DIR=$WT/perl BARNOWL_BIN_DIR=$WT $WT/barnowl -n $* 2>$H/stderr.txt; echo EXITED; sleep 600"; sleep 3; }
ow_cap(){ $T capture-pane -t $N -p -e > $1; read cx cy < <($T display -p -t $N '#{cursor_x} #{cursor_y}'); echo "$1:$cx:$cy"; }
ow_cmd(){ $T send-keys -t $N : ; sleep 0.3; $T send-keys -t $N -l "$1"; $T send-keys -t $N Enter; sleep ${2:-1}; }
