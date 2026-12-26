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
    ayugram-desktop
    bluez
    clang-manpages
    claude-code
    entr
    git
    google-chrome
    kdePackages.polkit-kde-agent-1
    man-db
    man-pages
    man-pages-posix
    mattermost-desktop
    nftables
    opencode
    qemu
    tree
    typst
    uv
    vim
    wl-clipboard
    xauth
    xwayland-satellite
    zen-browser
    zip
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts._0xproto
    nerd-fonts.droid-sans-mono
  ];
}
