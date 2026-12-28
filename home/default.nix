{ config, ... }:

{
  imports = [
    ./cursor.nix
    ./git.nix
    ./packages.nix
    ./programs/bat.nix
    ./programs/btop.nix
    ./programs/fzf.nix
    ./programs/hyprlock.nix
    ./programs/kitty.nix
    ./programs/niri.nix
    ./programs/rofi.nix
    ./programs/tmux.nix
    ./programs/zathura.nix
    ./programs/zsh.nix
    ./tg-ws-proxy.nix
    ./theme.nix
  ];

  home = {
    username = "dvrcky";
    homeDirectory = "/home/dvrcky";
    stateVersion = "26.05";
    sessionPath = [ "${config.home.homeDirectory}/.cargo/bin" ];
  };
}
