{ lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "claude-code"
      "discord"
      "discord-unwrapped"
      "google-chrome"
      "nvidia-kernel-modules"
      "nvidia-persistenced"
      "nvidia-settings"
      "nvidia-x11"
      "obsidian"
    ];

  environment.systemPackages = with pkgs; [
    amneziawg-tools
    bluez
    ffmpeg-headless
    kdePackages.polkit-kde-agent-1
    man-db
    man-pages
    man-pages-posix
    nftables
    xauth
    xwayland-satellite
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts._0xproto
    nerd-fonts.droid-sans-mono
    nerd-fonts.jetbrains-mono
  ];
}
