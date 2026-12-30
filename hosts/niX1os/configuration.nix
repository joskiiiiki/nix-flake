{ config, ... }:
{
  imports = [
    ../../nixos/audio.nix
    # ../../nixos/auto-upgrade.nix
    ../../nixos/bluetooth.nix
    ../../nixos/fonts.nix
    ../../nixos/home-manager.nix
    ../../nixos/network-manager.nix
    ../../nixos/nix.nix
    ../../nixos/fingerprint.nix
    ../../nixos/touch.nix
    ../../nixos/systemd-boot.nix
    ../../nixos/thinkfan.nix
    ../../nixos/timezone.nix
    ../../nixos/tuigreet.nix
    ../../nixos/users.nix
    ../../nixos/utils.nix
    ../../nixos/xdg-portal.nix
    ../../nixos/variables-config.nix

    ../../themes/stylix/vercel.nix

    ../../shared/configuration.nix

    ./hardware-configuration.nix
    ./variables.nix
  ];

  services.gvfs.enable = true;

  home-manager.users."${config.var.username}" = import ./home.nix;
  home-manager.backupFileExtension = "backup";
  # Don't touch this
  system.stateVersion = "26.05";
}
