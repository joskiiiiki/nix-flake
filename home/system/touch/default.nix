{ pkgs, lib, config, ... }:
let
  output = "eDP-1";
  c = config.lib.stylix.colors;

  # On-screen keyboard: osk show|hide|toggle
  osk = pkgs.writeShellApplication {
    name = "osk";
    runtimeInputs = [ pkgs.procps ];
    text = ''
      case "''${1:-toggle}" in
        show) sig=USR2 ;;
        hide) sig=USR1 ;;
        *) sig=RTMIN ;;
      esac
      pkill "-$sig" -x wvkbd-mobintl
    '';
  };

  # Toggle rotation lock (checked by the autorotate daemon)
  rotation-lock = pkgs.writeShellApplication {
    name = "rotation-lock";
    runtimeInputs = [ pkgs.libnotify ];
    text = ''
      lock="$XDG_RUNTIME_DIR/rotation-lock"
      if [ -e "$lock" ]; then
        rm "$lock" && notify-send -t 1500 "Rotation unlocked"
      else
        touch "$lock" && notify-send -t 1500 "Rotation locked"
      fi
    '';
  };

  niri-action = "${pkgs.niri}/bin/niri msg action";
  gestures = [
    # Edge swipes (one finger)
    "1,DU,B,*,R,${osk}/bin/osk toggle"
    "1,UD,T,*,R,${niri-action} toggle-overview"
    # Two-finger swipe down from the top edge: app launcher
    "2,UD,T,*,R,desktop-shell launcher"
    "1,RL,R,*,R,${niri-action} focus-column-right"
    "1,LR,L,*,R,${niri-action} focus-column-left"
    # Three-finger swipes anywhere
    "3,RL,*,*,R,${niri-action} focus-column-right"
    "3,LR,*,*,R,${niri-action} focus-column-left"
    "3,DU,*,*,R,${niri-action} focus-workspace-down"
    "3,UD,*,*,R,${niri-action} focus-workspace-up"
    "4,UD,*,*,R,${niri-action} close-window"
  ];

  # Gesture daemon; orientation comes from a file written by autorotate
  touch-gestures = pkgs.writeShellApplication {
    name = "touch-gestures";
    runtimeInputs = [ pkgs.lisgd ];
    text = ''
      o=$(cat "$XDG_RUNTIME_DIR/touch-orientation" 2>/dev/null || echo 0)
      exec lisgd -d /dev/input/touchscreen -o "$o" ${pkgs.lib.concatMapStringsSep " " (g: "-g ${pkgs.lib.escapeShellArg g}") gestures}
    '';
  };

  # Follows the accelerometer, rotates the output and restarts lisgd to match
  autorotate = pkgs.writeShellApplication {
    name = "autorotate";
    runtimeInputs = with pkgs; [ iio-sensor-proxy niri systemd ];
    text = ''
      lock="$XDG_RUNTIME_DIR/rotation-lock"

      rotate() {
        case "$1" in
          normal) t=normal o=0 ;;
          left-up) t=90 o=1 ;;
          bottom-up) t=180 o=2 ;;
          right-up) t=270 o=3 ;;
          *) return 0 ;;
        esac
        niri msg output ${output} transform "$t" || true
        if [ "$(cat "$XDG_RUNTIME_DIR/touch-orientation" 2>/dev/null)" != "$o" ]; then
          echo "$o" > "$XDG_RUNTIME_DIR/touch-orientation"
          systemctl --user restart touch-gestures || true
        fi
      }

      while read -r line; do
        [ -e "$lock" ] && continue
        case "$line" in
          *"orientation changed: "*) o="''${line##*: }" ;;
          *"(orientation: "*) o="''${line##*orientation: }" ;;
          *) continue ;;
        esac
        o="''${o%%[,)]*}"
        rotate "$o"
      done < <(monitor-sensor --accel)
    '';
  };

  # Bound to niri.service so these stop with the session. PartOf isn't enough:
  # it ignores niri quitting by itself, and they'd keep the old niri socket.
  graphicalService = description: exec: {
    Unit = {
      Description = description;
      BindsTo = [ "niri.service" ];
      After = [ "niri.service" ];
    };
    Service = {
      ExecStart = exec;
      Restart = "always";
      RestartSec = 2;
    };
    Install.WantedBy = [ "niri.service" ];
  };
in
{
  home.packages = [ pkgs.wvkbd osk rotation-lock ];

  systemd.user.services = {
    wvkbd = graphicalService "On-screen keyboard" (
      "${pkgs.wvkbd}/bin/wvkbd-mobintl --hidden -L 300"
      + " --bg ${c.base00} --fg ${c.base01} --fg-sp ${c.base02}"
      + " --press ${c.base0E} --press-sp ${c.base0E} --text ${c.base05} --text-sp ${c.base05}"
    );
    autorotate = graphicalService "Auto-rotate the internal display" "${autorotate}/bin/autorotate";
    touch-gestures = graphicalService "Touchscreen gestures" "${touch-gestures}/bin/touch-gestures";
  };
}
