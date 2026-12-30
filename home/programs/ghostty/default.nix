# Font and colors come from stylix
{ lib, config, ... }:
{
  programs.ghostty = {
    enable = true;
    settings = {
      keybind = [
        # splits
        "alt+q=new_split:auto"
        "alt+a=goto_split:previous"
        "alt+d=goto_split:next"
        "alt+c=close_surface"
        # Ghostty has no layouts, this only evens out the splits
        "shift+alt+q=equalize_splits"
        # tabs
        "ctrl+alt+a=previous_tab"
        "ctrl+alt+d=next_tab"
        "ctrl+alt+c=close_tab"
        "ctrl+alt+q=new_tab"
      ];

      scrollback-limit-lines = 10000;
      confirm-close-surface = false;
      font-thicken = true;

      # in cells, about 1200x600
      window-width = 131;
      window-height = 30;
      # about the same as kitty's 10pt
      window-padding-x = 12;
      window-padding-y = 12;
      window-decoration = "none";
      window-new-tab-position = "end";
      gtk-tabs-location = "bottom";

      background-opacity = lib.mkForce config.var.theme.system-opacity;
      background-blur = config.var.theme.blur;

      # text weight and line height like kitty; the default blending is thinner
      alpha-blending = "linear";
      adjust-cell-height = 1;
      # keep ligatures under the cursor
      font-shaping-break = "no-cursor";
      cursor-style = "bar";
    };
  };
}
