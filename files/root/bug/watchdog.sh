#!/bin/sh
. /root/bug/lib.sh
f=0
while :; do
  if httping -c 3 -t 5 -s "http://speed.cloudflare.com/__down?bytes=1000" >/dev/null 2>&1; then
    f=0
  else
    f=$((f+1))
    [ $f -lt 3 ] && { sleep 60; continue; }
    log "mati: $(cat $BUGDIR/current)"
    grep -vxF "$(cat $BUGDIR/current)" $BUGDIR/good > $BUGDIR/good.t
    mv $BUGDIR/good.t $BUGDIR/good
    n=$(head -1 $BUGDIR/good); [ -n "$n" ] && use "$n"
    f=0
  fi
  sleep 60
done
