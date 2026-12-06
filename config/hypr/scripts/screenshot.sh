# screenshot [region|screen|edit]
#   region: drag a box -> saved + copied, click the notification to annotate
#   screen: the monitor you're on -> saved + copied
#   edit:   drag a box -> straight into satty to draw on it
# Packaged as the `screenshot` command in modules/desktop.nix (deps come from there).

dir="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

# slurp in the purple theme (same colors as config/waybar/style.css)
pick() { slurp -b 120b1f66 -c c4a7ffff -s c4a7ff1a -w 2; }

case "${1:-region}" in
  region)
    geom=$(pick) || exit 0 # Esc cancels
    grim -g "$geom" "$file"
    ;;
  screen)
    grim -o "$(hyprctl monitors -j | jq -r '.[] | select(.focused) | .name')" "$file"
    ;;
  edit)
    geom=$(pick) || exit 0
    grim -g "$geom" - | satty --filename - --output-filename "$file"
    exit 0
    ;;
  *)
    echo "usage: screenshot [region|screen|edit]" >&2
    exit 1
    ;;
esac

wl-copy --type image/png < "$file"

# Waits in the background until the notification is clicked or times out
action=$(notify-send --app-name=Screenshot --icon="$file" --action=default=Annotate \
  "Screenshot saved" "Copied to clipboard · click to annotate")
if [ "$action" = default ]; then
  satty --filename "$file" --output-filename "$file"
fi
