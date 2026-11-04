# wm.sh <wt> <tag> <TERM> <mode: cmd|edit> <outdir>
source /workspace/w/tools/ow.sh
wt=$1; tag=$2; export OWTERM=$3; mode=$4; E=$5; mkdir -p $E
b=03-word-motion-$mode-TERM-$OWTERM-$tag; S=/tmp/wmshots; mkdir -p $S
rm -rf /tmp/pr190home/wm$tag; ow_start $wt wm$tag
if [ $mode = edit ]; then ow_cmd "perl BarnOwl::start_edit_win('editwin test', sub {}); 1" 1.5; sleep .3; $T send-keys -t $N -l "alpha beta gamma delta"; sleep .3; $T send-keys -t $N C-a
else $T send-keys -t $N : ; sleep .3; $T send-keys -t $N -l "alpha beta gamma delta"; sleep .3; $T send-keys -t $N C-a; fi
sleep .5; fr=("$(ow_cap $S/$b-0.ansi):start (Ctrl-A)")
i=0; for k in "Alt-Right:\e[1;3C" "Ctrl-Right:\e[1;5C" "Alt-Left:\e[1;3D" "Ctrl-Left:\e[1;5D"; do i=$((i+1)); n=${k%%:*}; s=${k#*:}
  $T send-keys -t $N -l "$(printf "$s")"; sleep .6; fr+=("$(ow_cap $S/$b-$i.ansi):after $n (${s//\\e/ESC})"); done
cxs=""; for f in "${fr[@]}"; do IFS=: read p x y rest <<< "$f"; cxs="$cxs $x"; done
echo "$b cursor_x:$cxs" >> $E/03-word-motion-cursor-x.txt
for j in "${!fr[@]}"; do python3 /workspace/w/tools/shot2.py $E/$b-step$j.png "PR #190 $tag TERM=$OWTERM $mode" "${fr[$j]}"; done
python3 /workspace/w/tools/shot2.py $E/$b.gif "PR #190 $tag TERM=$OWTERM $mode" "${fr[@]}"
$T send-keys -t $N C-c; sleep .3; $T send-keys -t $N C-c; ow_cmd quit 1; $T kill-session -t $N 2>/dev/null
