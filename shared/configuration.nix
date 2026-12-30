{ pkgs, inputs, ... }:
{
  environment.systemPackages = with pkgs; [

    geteduroam
    libfaketime
    ddcutil
    openjdk
    gradle-completion
    gradle
  ];
  xdg.terminal-exec.settings.default = [ "com.mitchellh.ghostty.desktop" ];
  imports = [
    ../home/system/niri/system.nix
    ../home/system/noctalia/system.nix
    ../home/system/mandara/system.nix
    ../nixos/printing.nix
    ../nixos/docker.nix
  ];
  stylix.targets.plymouth.enable = true;
  stylix.targets.plymouth.logo = ../logo.png;

  services.gvfs.enable = true;

  boot.kernelModules = [
    "i2c-dev"
    "i2c-algo-bit"
  ];
  hardware.i2c.enable = true;
  hardware.enableRedistributableFirmware = true;
}
