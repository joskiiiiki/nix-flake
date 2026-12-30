# Launcher for plain niri, when neither desktop shell runs, and the menus from
# `desktop-shell dmenu` (../mandara) there and under Mandara.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (config.var.theme) blur border-size rounding;
  c = config.lib.stylix.colors.withHashtag;
  opacity = if blur then config.var.theme.system-opacity else 1.0;
  # The family's real name; config.var.theme.font.name is only an alias that
  # fontconfig resolves
  font = "JetBrainsMono Nerd Font";
in
{
  programs.sherlock = {
    enable = true;

    # wl-clipboard-rs 0.7.0 doesn't compile with current Rust. Drop this once
    # nixpkgs' sherlock-launcher builds again.
    package = pkgs.sherlock-launcher.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace "$cargoDepsCopy"/source-registry-0/wl-clipboard-rs-0.7.0/src/copy.rs \
          --replace-fail "let result: Result<_, _> = results" "let result: Result<(), _> = results"
      '';
    });

    settings = {
      default_apps.terminal = "ghostty";
      appearance = {
        width = 620;
        height = 440;
        icon_size = 24;
      };
      behavior.n_clicks = 1;
      status_bar.enable = false;
      # `desktop-shell launcher` picks the cache file (../mandara)
      caching.enable = true;
      # as tall as the results, up to appearance.height
      expand = {
        enable = true;
        edge = "top";
        margin = 180;
      };
      # With a config file there are no default keys, not even Return. Bound keys
      # never reach the text field, so plain backspace must stay unbound.
      keybinds = {
        "return" = "exec";
        "kp_enter" = "exec";
        "ctrl-return" = "exec_inplace";
        "down" = "item_down";
        "up" = "item_up";
        "ctrl-j" = "item_down";
        "ctrl-k" = "item_up";
        "tab" = "arg_next";
        "shift-tab" = "arg_prev";
        "ctrl-i" = "toggle_context";
        "ctrl-backspace" = "clear_bar";
        "ctrl-<digit>" = "shortcut";
      };
    };

    launchers = [
      {
        name = "Calculator";
        type = "calculation";
        args.capabilities = [
          "calc.math"
          "calc.units"
        ];
        priority = 1;
        on_return = "copy";
      }
      {
        name = "Apps";
        alias = "app";
        type = "app_launcher";
        args = { };
        priority = 2;
        home = "Home";
      }
    ];

    # Extends sherlock's own stylesheet
    style = ''
      :root {
        --background: ${c.base00};
        --foreground: ${c.base02};
        --text: ${c.base05};
        --border: ${c.base03};
        --arg-bar: ${c.base0D};
        --tag-background: ${c.base02};
        --tag-color: ${c.base05};
        --error: ${c.base08};
        --warning: ${c.base09};
        --success: ${c.base0B};
      }

      * {
        font-family: "${font}";
      }

      window:not(#backdrop) {
        background: alpha(${c.base00}, ${toString opacity});
        border: ${toString border-size}px solid ${c.base03};
        border-radius: ${toString rounding}px;
      }

      /* only the window has a background, or the transparency adds up */
      scrolledwindow > viewport,
      scrolledwindow > viewport > *,
      listview,
      gridview,
      #search-bar {
        background: transparent;
      }

      /* room for the prompts of the menus */
      #search-bar entry {
        min-width: 400px;
      }

      #search-bar-holder {
        border-bottom: 1px solid ${c.base02};
      }

      .tile {
        border-radius: ${toString (lib.max 0 (rounding - 4))}px;
      }

      row:selected .tile #title {
        color: ${c.base0D};
      }

      image {
        color: ${c.base04};
      }

      #shortcut-holder {
        box-shadow: none;
      }
    '';
  };

  # Without these two files sherlock never uses its cache
  xdg.configFile."sherlock/sherlock_alias.json".text = "{}";
  xdg.configFile."sherlock/sherlockignore".text = "";
}
