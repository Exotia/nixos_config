#!/bin/sh
# REC pill: shown while `record` runs (config/hypr/scripts/record.sh), hidden otherwise.
# record.sh refreshes it with `pkill -RTMIN+8 waybar`.
pidfile="${XDG_RUNTIME_DIR:-/tmp}/record.pid"
if [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile")" 2>/dev/null; then
  echo '{"text": "󰑊 REC", "class": "recording", "tooltip": "Recording · click to stop"}'
else
  echo '{"text": ""}'
fi
