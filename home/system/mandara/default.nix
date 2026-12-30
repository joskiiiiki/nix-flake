# Mandara: the default desktop shell, with dms (../dms) as the second one.
#
# niri starts Mandara once at login (../niri) and nothing restarts either shell.
# `desktop-shell use dms` (or `toggle`) swaps them, `desktop-shell exit` leaves
# plain niri. Only one runs at a time: both want the notification and polkit names.
{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  inherit (config.var.theme) blur border-size gaps-in rounding;
  transparency = if blur then config.var.theme.system-opacity else 1.0;
  # The family's real name; config.var.theme.font.name is only an alias that
  # fontconfig resolves
  font = "JetBrainsMono Nerd Font";
  outer-rounding = rounding + gaps-in * 2;

  # Seed colors from the stylix base16 scheme, with the same roles as the dms
  # theme (../dms). Mandara derives the remaining tokens from these.
  theme =
    let
      c = config.lib.stylix.colors;
    in
    (pkgs.formats.toml { }).generate "mandara-system-theme.toml" {
      id = "system";
      name = "System";
      description = "The stylix base16 colors.";
      oled = c.base00 == "000000";

      dark = builtins.mapAttrs (_: v: "#${v}") {
        surface = c.base00;
        surface_dim = c.base00;
        # Mandara lightens this one step for tiles and buttons, which then
        # land on base02 like surfaceContainerHigh in dms
        surface_variant = lib.colors.mixHex 0.5 c.base01 c.base02;
        on_surface = c.base05;
        on_surface_variant = c.base04;
        outline = c.base03;

        primary = c.base0D;
        on_primary = c.base00;
        secondary = c.base0E;
        # not base0C: vercel uses the same blue for it as for base0D
        tertiary = c.base0B;

        error = c.base08;
        success = c.base0B;
        warning = c.base09;
      }
      // {
        glass_alpha = transparency;
      };
    };

  desktop-shell = pkgs.writeShellApplication {
    name = "desktop-shell";
    runtimeInputs = [
      pkgs.clipman
      pkgs.procps
      config.programs.sherlock.package
    ];
    text = ''
      running() {
        pgrep -u "$(id -u)" -f "^([^ ]*/)?$1 run( |\$)" >/dev/null
      }

      current() {
        if running mandara; then
          echo mandara
        elif running dms; then
          echo dms
        else
          echo none
        fi
      }

      # Returns once the shell is gone, so the next one can take its D-Bus names
      stop() {
        case "$(current)" in
          mandara) mandara msg quit >/dev/null || true ;;
          dms) dms kill >/dev/null || true ;;
          none) return 0 ;;
        esac
        for _ in {1..50}; do
          [ "$(current)" = none ] && return 0
          sleep 0.1
        done
        echo "desktop-shell: $(current) did not exit" >&2
        return 1
      }

      # niri starts it, so it doesn't depend on the calling terminal.
      # `mandara run` skips Mandara's own restart supervisor.
      start() {
        case "$1" in
          mandara) niri msg action spawn -- mandara run ;;
          dms) niri msg action spawn -- env QS_DISABLE_CRASH_HANDLER=1 dms run ;;
        esac
      }

      usage() {
        echo "usage: desktop-shell current | use dms|mandara | toggle | exit | launcher | clipboard | powermenu | dmenu [-p PROMPT]" >&2
        exit 64
      }

      cmd="''${1:-}"
      [ $# -gt 0 ] && shift

      case "$cmd" in
        current) current ;;
        use)
          case "''${1:-}" in
            dms | mandara)
              stop
              start "$1"
              ;;
            *) usage ;;
          esac
          ;;
        toggle)
          if [ "$(current)" = mandara ]; then next=dms; else next=mandara; fi
          stop
          start "$next"
          ;;
        exit) stop ;;
        launcher | clipboard | powermenu)
          case "$(current):$cmd" in
            mandara:launcher) mandara msg launcher toggle ;;
            mandara:clipboard) mandara msg panel toggle clipboard ;;
            mandara:powermenu) mandara msg session menu toggle ;;
            dms:launcher) dms ipc call spotlight toggle ;;
            dms:clipboard) dms ipc call clipboard toggle ;;
            dms:powermenu) dms ipc call powermenu open ;;
            none:launcher)
              # One app cache per system generation: sherlock looks for changed apps
              # by mtime, which is always 1970 in the nix store
              system=$(basename "$(readlink /run/current-system)")
              exec sherlock --cache "$XDG_RUNTIME_DIR/sherlock-''${system%%-*}.bin" </dev/null
              ;;
            none:clipboard) exec clipman pick --tool=CUSTOM --tool-args="$0 dmenu" ;;
            # the script in home/scripts/system has its own menu for plain niri
            none:powermenu) exec powermenu ;;
          esac
          ;;
        dmenu)
          case "$(current)" in
            dms) exec dms dmenu "$@" ;;
            # Mandara has no dmenu mode
            mandara | none)
              # sherlock exits with 0 even when nothing was picked
              picked=$(sherlock --method print "$@")
              [ -n "$picked" ] || exit 1
              printf '%s\n' "$picked"
              ;;
          esac
          ;;
        *) usage ;;
      esac
    '';
  };
in
{
  imports = [ inputs.mandara.homeManagerModules.default ];

  # config.toml is managed here: Mandara Studio only previews changes. To keep
  # some, `mandara msg config export FILE changes` lists what differs from the
  # defaults, and those values go into `settings`.
  programs.mandara = {
    enable = true;

    # Only what differs from Mandara's defaults
    settings = {
      theme.source = {
        kind = "preset";
        preset = "system";
      };
      appearance = {
        icon_theme = "Colloid";
        icons_offered = true;
      };
      typography = {
        ui_font = font;
        display_font = font;
        mono_font = font;
      };

      bars = {
        order = [ "main" ];
        main = {
          name = "Main bar";
          layout = "floating-pills";
          capsules = true;
          height = 40.0;
          left = [
            "active-window"
            "resources"
            "weather"
          ];
          right = [
            "clipboard"
            "tray"
            "network"
            "bluetooth"
            "audio"
            "notifications"
            "power"
            "session"
          ];
          # Items placed by hand, which presets and Looks leave alone
          yours = [
            "resources"
            "wallpaper"
            "power"
            "weather"
          ];
          shadow = true;
          opacity = transparency;
          # Behind the bar and the panels it opens. niri's layer-rule makes it
          # the live (non-xray) blur (../niri).
          inherit blur;
          rim_width = border-size;
          corner_radius = 22;
          panel_radius = outer-rounding;
        };
      };
      panels.opacity = transparency;
      sidebar.look = {
        opacity = transparency;
        radius = outer-rounding;
        card_radius = rounding;
      };

      launcher.look = {
        style = "beacon";
        position = "center";
        search_position = "top";
        group_results = true;
        hints = true;
      };

      dock = {
        auto_hide = "always";
        icon_size = 40.0;
        spacing = 4.0;
        margin = 5.0;
        indicator = "bar";
        magnification = false;
        trash = false;
        pins_version = 1;
        grain.style = "none";
      };
      grain = lib.genAttrs [ "bars" "cards" "launcher" "panels" "studio" ] (_: {
        style = "none";
      });
      plugins = {
        defaults_version = 1;
        enabled = [
          "dock"
          "resources"
          "wallpaper"
          "power"
          "weather"
        ];
      };

      notifications = {
        timeout_low = 5.0;
        timeout_normal = 5.0;
        timeout_critical = 0.0;
        history_max = 50;
        history_max_age_hours = 7 * 24;
      };
      session_menu = {
        hold_to_confirm = true;
        hold_ms = 500;
        default_action = "logout";
      };

      # shared: the weather uses this place instead of its own setting
      location = {
        shared = true;
        mode = "manual";
        name = "Munich";
        latitude = 48.15035;
        longitude = 11.58137;
      };

      wallpaper = {
        directory = "~/Pictures/wallpapers";
        path = "${config.home.homeDirectory}/Pictures/wallpapers/palettify-sam-roy-wSKRa4Kyp4M-unsplash.jpg";
      };
    };
  };

  xdg.configFile."mandara/themes/system.toml".source = theme;

  # Rebuilds replace a config.toml edited through Studio. The edited file becomes
  # config.toml.backup, overwriting the previous backup.
  xdg.configFile."mandara/config.toml".force = true;

  home.packages = [ desktop-shell ];
}
