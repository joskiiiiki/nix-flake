# - ## System
#-
#- Usefull quick scripts
#-
#- - `menu` - Open wofi with drun mode. (wofi)
#- - `powermenu` - Open power dropdown menu. (wofi)
#- - `lock` - Lock the screen. (hyprlock)
{ pkgs, ... }:

let
  dmenu =
    {
      pl ? "",
    }:
    "desktop-shell dmenu -p \"${pl} \"";

  dyntarget = pkgs.writeShellScriptBin "pick-dyn-target" /* bash */ ''
    # Nothing to do when the pick is cancelled
    id=$(niri msg --json pick-window | ${pkgs.jq}/bin/jq -e .id) || exit 0
    niri msg action set-dynamic-cast-window --id "$id"
  '';
  mirror =

    pkgs.writeScriptBin "screen-mirror" # nu
      ''
        #!/usr/bin/env nu
        let focused: string = niri msg --json focused-output | from json | get name
        let outputs: list = niri msg --json outputs | from json | columns 

        let unfocused_outputs = $outputs | where $it != $focused;

        let target = $unfocused_outputs | to text | ${dmenu { pl = "Select an output..."; }}

        ${pkgs.wl-mirror}/bin/wl-mirror --fullscreen-output $target $focused
      '';

  powermenu = pkgs.writeScriptBin "powermenu" /* nu */ ''
    #!/usr/bin/env nu
    if (desktop-shell current) != "none" {
      desktop-shell powermenu
    } else {
      let opts = {
        "󰍃  Logout": {|| niri msg action quit}
        "  Suspend": {|| systemctl suspend}
        "󰑐  Reboot": {|| systemctl reboot}
        "󰿅  Shutdown": {|| systemctl poweroff}
      }

      let selected = $opts | columns | str join "\n" | ${dmenu { pl = "Select an action ..."; }}

      do ($opts | get $selected)
    }
  '';
  powermode = pkgs.writeScriptBin "powermode" /* nu */ ''
    #!/usr/bin/env nu
    let opts = {
      "󰾆  Battery Saver": "power-saver"
      "󰾅  Balanced": "balanced"
      "󰓅  Performance": "performance"
    }

    let selected = $opts | columns | str join "\n" | ${dmenu { pl = "Select an action ..."; }}

    let value = $opts | get $selected
    powerprofilesctl set $value
    notify-send $"($selected) enabled" -a "Power Profiles" -i battery-symbolic

    '';

  quickmenu = pkgs.writeScriptBin "quickmenu" /* nu */ ''
      #!/usr/bin/env nu
      let opts = {
          "󰈊  Hyprpicker": {|| sleep 200ms;  ${pkgs.hyprpicker}/bin/hyprpicker -a}
          "󰈊  Dynamic Cast Target": {|| sleep 200ms; pick-dyn-target}
          "󱜤  Screen Mirror": {|| screen-mirror}
          "󰚥  Power Mode": {|| powermode}
          "󰍹  Switch Shell": {|| desktop-shell toggle}
          "󰗼  Exit Shell": {|| desktop-shell exit}
      }

      let selected = $opts | columns | str join "\n" | ${dmenu { pl = "Select an action ..."; }}
      do ($opts | get $selected)
  '';

in
{
  home.packages = [
    dyntarget
    powermenu
    quickmenu
    mirror
    powermode
  ];
}
