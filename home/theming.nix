{ pkgs, ... }:

let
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
    gtk3.extraConfig.gtk-application-prefer-dark-theme = 1;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = 1;
  };

  # Pixora Dark falls back to breeze-dark for icons it doesn't have
  home.packages = [ pkgs.kdePackages.breeze-icons ];

  # The freedesktop "prefer dark" setting. Browsers, Electron apps (Vesktop,
  # Spotify) and libadwaita apps read it via the xdg settings portal.
  # icon-theme is also read by Qt's adwaita platform theme.
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    icon-theme = "pixora-dark";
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

  # Qt apps (Dolphin, KeePassXC) follow the dark Adwaita style
  qt = {
    enable = true;
    platformTheme.name = "adwaita";
    style.name = "adwaita-dark";
  };
}
