# live2.sh <label> <outdir> <inject.pl> <wt:tag>... -- [extra cmds]
source /workspace/w/tools/ow.sh
lab0=$1; E=$2; P=$3; shift 3; bs=(); while [ "$1" != "--" ] && [ -n "$1" ]; do bs+=("$1"); shift; done; shift
extra=("$@"); mkdir -p $E
for b in "${bs[@]}"; do wt=${b%%:*}; tag=${b##*:}
  rm -rf /tmp/pr190home/r$tag; ow_start $wt r$tag
  ow_cmd "perl do '$P'; die \$@ if \$@; 'injected'" 2
  ow_cmd "filter zonly type ^zephyr$" 0.5; ow_cmd "view zonly" 1
  f=$(ow_cap $E/live-$tag-default.ansi); python3 /workspace/w/tools/shot2.py $E/live-$tag-default.png "$lab0 $tag ($wt)" "$f:default style"
  i=0; for c in "${extra[@]}"; do i=$((i+1)); ow_cmd "$c" 1.5; f=$(ow_cap $E/live-$tag-$i.ansi); python3 /workspace/w/tools/shot2.py $E/live-$tag-$i.png "$lab0 $tag ($wt)" "$f:after :$c"; done
  ow_cmd "quit" 1; $T kill-session -t $N 2>/dev/null
done
