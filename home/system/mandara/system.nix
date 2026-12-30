# System side of Mandara: the lock screen's PAM service, polkit, D-Bus services.
# The NixOS module itself is imported in flake.nix.
{
  programs.mandara = {
    enable = true;
    binaryCache.enable = true;
  };
}
