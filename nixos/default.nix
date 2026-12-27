{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./desktop.nix
    ./hardware.nix
    ./nix.nix
    ./packages.nix
    ./power.nix
    ./users.nix
    ./zapret.nix
    ../nixvim/nixvim.nix
  ];

  networking.hostName = "navi";
  time.timeZone = "Europe/Saratov";

  system.stateVersion = "24.11";
}
