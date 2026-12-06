{ inputs, lib, ... }:

# Claude Code and its plugins. Plugin sources are flake inputs (see flake.nix).
# Update them with `nix flake update`, then `nrs`.
let
  plugins = {
    superpowers = inputs.superpowers;
    ponytail = inputs.ponytail;
    graphify = inputs.graphify;
    frontend-design = "${inputs.claude-plugins-official}/plugins/frontend-design";

    # mods
    show-your-work = inputs.show-your-work;
    plan-progress = "${inputs.cc-mods}/mods/plan-progress/plugins/plan-progress";
    filetree = inputs.filetree;
    effortless = inputs.effortless;
    flightdeck = inputs.flightdeck;
    prompt-cache-control = "${inputs.claude-code-templates}/cli-tool/components/mods/observability/prompt-cache-control";
    cache-tax = inputs.cache-tax;
    time-machine = inputs.time-machine;
  };
in
{
  programs.claude-code = {
    enable = true;
    mutableSettings = true; # keep settings.json writable for /config
  };

  # Not using `programs.claude-code.plugins`: its wrapper symlinks each
  # top-level entry into a separate store path, and Claude Code rejects
  # plugin files whose real path leaves the plugin directory
  # ("Path escapes plugin directory"). Linking the whole directory as one
  # symlink keeps every file inside the plugin's real path. All these
  # sources ship their own .claude-plugin/plugin.json.
  home.file = lib.mapAttrs' (name: src:
    lib.nameValuePair ".claude/skills/${name}" { source = src; }
  ) plugins;
}
