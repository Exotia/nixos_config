# record [region|screen]: start a screen recording, or stop the one running
#   region: drag a box    screen: the monitor you're on
# Records desktop audio too. Saved to ~/Videos/Recordings.
# Packaged as the `record` command in modules/desktop.nix (deps come from there).

pidfile="${XDG_RUNTIME_DIR:-/tmp}/record.pid"
bar() { pkill -RTMIN+8 waybar || true; } # refresh the REC pill (config/waybar)

if [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile")" 2>/dev/null; then
  kill -INT "$(cat "$pidfile")" # gpu-screen-recorder finishes the file on SIGINT
  exit 0
fi

dir="${XDG_VIDEOS_DIR:-$HOME/Videos}/Recordings"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).mp4"

case "${1:-region}" in
  region)
    geom=$(slurp -b 120b1f66 -c ff5c8aff -s ff5c8a1a -w 2 -f '%wx%h+%x+%y') || exit 0 # Esc cancels
    target=(-w region -region "$geom")
    ;;
  screen)
    target=(-w "$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')")
    ;;
  *)
    echo "usage: record [region|screen]" >&2
    exit 1
    ;;
esac

# from the system (programs.gpu-screen-recorder), so it gets the capture permission wrapper
gpu-screen-recorder "${target[@]}" -f 60 -a default_output -o "$file" &
pid=$!
echo "$pid" > "$pidfile"
bar
notify-send --app-name=Recording --expire-time=2000 "Recording started" "Press the same keys again to stop"

status=0
wait "$pid" || status=$?
rm -f "$pidfile"
bar

if [ "$status" -ne 0 ] || [ ! -s "$file" ]; then
  notify-send --app-name=Recording --urgency=critical "Recording failed" \
    "gpu-screen-recorder exited with code $status"
  exit 1
fi

action=$(notify-send --app-name=Recording --action=default=Play \
  "Recording saved" "$(basename "$file") · click to play")
if [ "$action" = default ]; then
  mpv "$file"
fi
