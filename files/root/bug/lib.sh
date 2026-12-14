#!/bin/sh
HILINK=${HILINK:-192.168.8.1}
BUGDIR=/root/bug
LOG=$BUGDIR/bug.log
[ -f $BUGDIR/profile.conf ] && . $BUGDIR/profile.conf

log(){ echo "$(date +%s) $*" >>"$LOG"; }

hl_tok(){
  curl -s -m 5 "http://$HILINK/api/webserver/SesTokInfo" \
  | sed -n 's:.*<SessionID>\(.*\)</SessionID>.*:\1:p'
}

hl_quota(){
  tok=$(hl_tok); [ -z "$tok" ] && { echo 0; return; }
  curl -s -m 5 -H "Cookie: SessionID=$tok" \
    "http://$HILINK/api/monitoring/month_statistics" \
  | sed -n 's:.*<CurrentMonthDownload>\([0-9]*\)</CurrentMonthDownload>.*:\1:p'
}
