{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ollama
    dosbox-x
    awww
    brightnessctl
    clang
    cmake
    curl
    dconf
    discord
    gdb
    gf
    gnumake
    htop
    libreoffice
    lsd
    obsidian
    playerctl
    qbittorrent
    ranger
    rustc
    rustup
    unzip
    wget
  ];
}
