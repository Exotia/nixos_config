#!/usr/bin/env bash
# Scrolling "title - artist" for waybar (replaces zscroll, which was removed from nixpkgs).
WIDTH=20
offset=0
last=""
while :; do
    text=$(playerctl metadata --format '{{title}} - {{artist}}' 2>/dev/null)
    if [ "$text" != "$last" ]; then offset=0; last=$text; fi
    if [ ${#text} -le $WIDTH ]; then
        echo "$text"
    else
        loop="$text   $text"
        echo "${loop:offset:WIDTH}"
        offset=$(( (offset + 1) % (${#text} + 3) ))
    fi
    sleep 0.3
done
