#!/bin/sh
# akhara ended by a signal takes its engines along: they are in process groups of their own,
# and one that is busy does not notice that its stdin closed.
#   signal_kills_engines.sh AKHARA FAKE_ENGINE
dir="$(mktemp -d)" || exit 1
printf '#!/bin/sh\necho $$ > "%s/pid"\nexec "%s" --hang-at 1 --log "%s/log"\n' "$dir" "$2" "$dir" > "$dir/engine.sh"
"$1" --engine name=A "cmd=/bin/sh $dir/engine.sh" --engine name=B "cmd=\"$2\"" --rounds 1 --tc 60+0 > /dev/null 2>&1 &
akhara=$!
tries=0
until grep -q '^go' "$dir/log" 2> /dev/null || [ $tries -ge 50 ]; do sleep 0.1; tries=$((tries + 1)); done
engine="$(cat "$dir/pid")"
kill -TERM $akhara
wait $akhara 2> /dev/null
code=$?
tries=0
while kill -0 "$engine" 2> /dev/null && [ $tries -lt 20 ]; do sleep 0.1; tries=$((tries + 1)); done
left=0
kill -9 "$engine" 2> /dev/null && left=1
rm -rf "$dir"
[ $left -eq 0 ] || { echo "the engine outlived akhara"; exit 1; }
# 128 + SIGTERM: ended by the signal, not by the handler's own exit
[ $code -eq 143 ] || { echo "akhara ended with $code"; exit 1; }
