{ pkgs, lib, ... }:

let
  # Purple palette, same as config/waybar/style.css
  c = {
    bg = "120b1f"; # dark-9: darkest background
    bg2 = "1c1230"; # dark-8
    bg3 = "2b1d47"; # dark-7: buttons, troughs
    bg4 = "3e2c63"; # dark-6: hover, alternate
    muted = "8f80b3"; # dark-5: inactive text
    text = "ece4ff";
    accent = "c4a7ff"; # lilac
    accent2 = "e07ef0"; # magenta
    danger = "ff5c8a";
    ok = "a6e3c4";
    warn = "f5b98a";
  };
  # "c4a7ff" -> "196,167,255" (KDE color format)
  rgb = hex: lib.concatMapStringsSep "," (i: toString (lib.fromHexString (builtins.substring i 2 hex))) [ 0 2 4 ];

  # One KDE color group: background, alternate background, text
  kdeColors = bg: alt: fg: {
    BackgroundNormal = rgb bg;
    BackgroundAlternate = rgb alt;
    ForegroundNormal = rgb fg;
    ForegroundInactive = rgb c.muted;
    ForegroundActive = rgb c.accent2;
    ForegroundLink = rgb c.accent;
    ForegroundVisited = rgb c.accent2;
    ForegroundNegative = rgb c.danger;
    ForegroundNeutral = rgb c.warn;
    ForegroundPositive = rgb c.ok;
    DecorationFocus = rgb c.accent;
    DecorationHover = rgb c.accent2;
  };

  font = "DepartureMono Nerd Font Propo";
  # Qt font string: family,size,-1,5,weight 400 (Regular),...
  qtFont = size: "${font},${toString size},-1,5,400,0,0,0,0,0,0,0,0,0,0,1";

  # Not in nixpkgs, so it's packaged from GitHub. To update it, change `rev`
  # and set `hash = "";`. The next rebuild fails and prints the correct hash.
  pixora-icons = pkgs.stdenvNoCC.mkDerivation {
    pname = "pixora-icons";
    version = "unstable-2026-11-20";
    src = pkgs.fetchFromGitHub {
      owner = "tsora1603";
      repo = "pixora-icons";
      rev = "4b3ba3616e128a893730d85dcbf0227f61699d0c";
      hash = "sha256-HbGzGEXp1cHbMl7uKm744eCXGibRx1bB6npeLqziW0o=";
    };
    dontBuild = true;
    dontFixup = true; # plain icon files; keep the theme's internal symlinks as-is
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/icons
      cp -r pixora pixora-dark pixora-accent $out/share/icons/
      runHook postInstall
    '';
  };

  # Pixel-art cursor to match Pixora. Only distributed via the AUR (no upstream
  # repo), so it's pinned to an AUR commit `id`. Native size is 32px only.
  pixelfun-cursors = pkgs.stdenvNoCC.mkDerivation {
    pname = "pixelfun-cursors";
    version = "unstable-2021-10-19";
    src = pkgs.fetchurl {
      name = "xcur-pixelfun-all-merge.tar.zst";
      url = "https://aur.archlinux.org/cgit/aur.git/plain/xcur-pixelfun-all-merge.tar.zst?h=xcursor-pixelfun-all&id=6a934f716347e18dc29e110fef5d303abb4ba033";
      hash = "sha256-BRz1Osw2a5D937icfPeGd4NP5kD4J08Ch0qhMigflrc=";
    };
    nativeBuildInputs = [ pkgs.zstd ];
    sourceRoot = ".";
    dontBuild = true;
    dontFixup = true;
    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/icons
      cp -r pixelfun* $out/share/icons/
      runHook postInstall
    '';
  };
in
# One static dark theme for everything (no switching).
{
  # GTK apps (Firefox, Thunderbird, KeePassXC dialogs, ...)
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    iconTheme = {
      name = "pixora-dark"; # the theme's directory name (light variant: "pixora")
      package = pixora-icons;
    };
    font = {
      name = font;
      size = 10;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
    # libadwaita (GTK4) apps take their colors from these names, so every
    # GTK4 app (installed now or later) gets the purple palette
    gtk4.extraCss = ''
      @define-color accent_color #${c.accent};
      @define-color accent_bg_color #${c.accent};
      @define-color accent_fg_color #${c.bg};
      @define-color destructive_color #${c.danger};
      @define-color destructive_bg_color #${c.danger};
      @define-color success_color #${c.ok};
      @define-color warning_color #${c.warn};
      @define-color window_bg_color #${c.bg};
      @define-color window_fg_color #${c.text};
      @define-color view_bg_color #${c.bg2};
      @define-color view_fg_color #${c.text};
      @define-color headerbar_bg_color #${c.bg2};
      @define-color headerbar_fg_color #${c.text};
      @define-color headerbar_backdrop_color #${c.bg};
      @define-color sidebar_bg_color #${c.bg};
      @define-color sidebar_fg_color #${c.text};
      @define-color card_bg_color #${c.bg3};
      @define-color card_fg_color #${c.text};
      @define-color popover_bg_color #${c.bg2};
      @define-color popover_fg_color #${c.text};
      @define-color dialog_bg_color #${c.bg2};
      @define-color dialog_fg_color #${c.text};
    '';
  };

  # Pixora Dark falls back to breeze-dark for icons it doesn't have
  home.packages = [ pkgs.kdePackages.breeze-icons ];

  # Sets XCURSOR_THEME/SIZE, ~/.icons/default and the GTK cursor
  home.pointerCursor = {
    package = pixelfun-cursors;
    name = "pixelfun3-eclipse";
    size = 32; # the only size it ships; anything else gets scaled blurry
    gtk.enable = true;
    x11.enable = true; # XWayland apps
  };

  # The freedesktop "prefer dark" setting. Browsers, Electron apps (Vesktop,
  # Spotify) and libadwaita apps read it via the xdg settings portal.
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    icon-theme = "pixora-dark";
    font-name = "${font} 10";
    monospace-font-name = "DepartureMono Nerd Font Mono 10";
  };

  # Fuzzel ignores the GTK setting and defaults to hicolor, so set it here too
  programs.fuzzel = {
    enable = true;
    settings = {
      main.icon-theme = "pixora-dark";
      # Purple palette, matches config/waybar/style.css (RRGGBBAA)
      colors = {
        background = "120b1ff0";
        text = "ece4ffff";
        prompt = "c4a7ffff";
        input = "ece4ffff";
        placeholder = "8f80b3ff";
        match = "e07ef0ff";
        selection = "2b1d47ff";
        selection-text = "ece4ffff";
        selection-match = "e07ef0ff";
        border = "c4a7ffcc";
      };
      border = {
        width = 2;
        radius = 8; # close to the window rounding
      };
    };
  };

  # Notifications: same purple pills as waybar/swayosd. Click = the notification's
  # action (e.g. annotate a screenshot), right click = dismiss.
  services.mako = {
    enable = true;
    settings = {
      font = "DepartureMono Nerd Font Propo 11";
      background-color = "#120b1ff0";
      text-color = "#ece4ff";
      border-color = "#c4a7ff66";
      progress-color = "over #3e2c63";
      border-size = 1;
      border-radius = 12;
      padding = "10,14";
      margin = "10";
      outer-margin = "6"; # lines up with the waybar pills
      width = 360;
      max-icon-size = 64; # screenshot thumbnail
      default-timeout = 6000;
      anchor = "top-right";
      "urgency=critical" = {
        border-color = "#ff5c8a";
        default-timeout = 0;
      };
      "app-name=Recording" = {
        border-color = "#ff5c8acc";
      };
    };
  };

  # Screenshot annotation (`screenshot edit`, or click the screenshot notification).
  # Enter copies, Ctrl+S saves (to the file it was opened from), Esc closes.
  xdg.configFile."satty/config.toml".source = (pkgs.formats.toml { }).generate "satty.toml" {
    general = {
      early-exit = [ "copy" "save" ];
      corner-roundness = 8;
      initial-tool = "arrow";
      copy-command = "wl-copy";
      save-after-copy = true;
      actions-on-enter = [ "save-to-clipboard" ];
      no-window-decoration = true;
      title = "Satty";
    };
    font.family = "DepartureMono Nerd Font Propo";
    # Purple palette from config/waybar/style.css
    color-palette.palette = [ "#c4a7ffff" "#e07ef0ff" "#ff5c8aff" "#f5b98aff" "#a6e3c4ff" "#ece4ffff" ];
  };

  # Qt apps (Dolphin, KeePassXC, any Qt app installed later): KDE's platform
  # theme reads ~/.config/kdeglobals, which gets the purple palette, Pixora
  # icons and DepartureMono below. Breeze is the widget style it's drawn with.
  qt = {
    enable = true;
    platformTheme.name = "kde";
    style.name = "breeze";
    kde.settings.kdeglobals = {
      General = {
        ColorScheme = "Purple"; # just a label; the colors are the groups below
        font = qtFont 10;
        menuFont = qtFont 10;
        toolBarFont = qtFont 10;
        smallestReadableFont = qtFont 8;
        fixed = "DepartureMono Nerd Font Mono,10,-1,5,400,0,0,0,0,0,0,0,0,0,0,1";
      };
      WM.activeFont = qtFont 10;
      Icons.Theme = "pixora-dark";
      KDE.widgetStyle = "Breeze";

      #                    background  alternate  text
      "Colors:Window" = kdeColors c.bg2 c.bg3 c.text; # window, sidebars (Dolphin's Places)
      "Colors:View" = kdeColors c.bg c.bg2 c.text; # file lists, text fields
      "Colors:Button" = kdeColors c.bg3 c.bg4 c.text;
      "Colors:Header" = kdeColors c.bg2 c.bg3 c.text; # toolbars
      "Colors:Tooltip" = kdeColors c.bg c.bg2 c.text;
      "Colors:Complementary" = kdeColors c.bg c.bg2 c.text;
      "Colors:Selection" = kdeColors c.accent c.accent2 c.bg; # lilac selection, dark text
    };
  };
}
