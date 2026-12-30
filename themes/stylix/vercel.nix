{ pkgs, inputs, ... }:
{
  stylix = {
    enable = true;

    # Vercel Dark (colors from home/programs/helix/themes/vercel.toml)
    base16Scheme = {
      base00 = "#000000";
      base01 = "#0a0a0a";
      base02 = "#1a1a1a";
      base03 = "#878787";
      base04 = "#a1a1a1";
      base05 = "#ededed";
      base06 = "#fafafa";
      base07 = "#ffffff";
      base08 = "#f75f8f";
      base09 = "#ff9907";
      base0A = "#ff9907";
      base0B = "#62c073";
      base0C = "#52a8ff";
      base0D = "#52a8ff";
      base0E = "#c472fb";
      base0F = "#003870";
    };

    cursor = {
      package = pkgs.whitesur-cursors;
      name = "WhiteSur-cursors";
      size = 24;
    };

    fonts = {
      monospace = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrains Mono Nerd Font";
      };
      sansSerif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrains Mono Nerd Font";
      };
      serif = {
        package = pkgs.nerd-fonts.jetbrains-mono;
        name = "JetBrains Mono Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        applications = 11;
        desktop = 11;
        popups = 11;
        terminal = 11;
      };
    };
    opacity.terminal = 0.8;
    polarity = "dark";
    image = ./a.png;
  };
  stylix.targets.chromium.enable = true;
  stylix.targets.gtk.enable = true;
  # stylix.targets.hyprland.hyprpaper.enable = false;

  stylix.targets.nixvim.enable = false;
}
