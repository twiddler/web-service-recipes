{ lib, ... }:
{
  # Generated at install time by 6-prepare-nixos-config.sh; kept optional so `nix eval` works in this repo beforehand.
  imports = lib.optional (builtins.pathExists ../../hardware-configuration.nix) ../../hardware-configuration.nix;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.networkmanager.enable = true;
}
