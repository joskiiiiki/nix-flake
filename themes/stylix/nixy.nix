{ pkgs, inputs, ... }:
{
  stylix = {
    enable = true;

    # Black with white/slate accents
    base16Scheme = {
      base00 = "#000000";
      base01 = "#0f172a";
      base02 = "#1e293b";
      base03 = "#64748b";
      base04 = "#94a3b8";
      base05 = "#e2e8f0";
      base06 = "#f1f5f9";
      base07 = "#ffffff";
      base08 = "#cbd5e1";
      base09 = "#94a3b8";
      base0A = "#e2e8f0";
      base0B = "#b0bccd";
      base0C = "#cbd5e1";
      base0D = "#f8fafc";
      base0E = "#94a3b8";
      base0F = "#64748b";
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
