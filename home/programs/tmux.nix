{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    plugins = [
      pkgs.tmuxPlugins.vim-tmux-navigator
      pkgs.tmuxPlugins.sensible
    ];
    extraConfig = ''
      set -g allow-passthrough on
      set -g visual-activity off
      set -g focus-events on
    '';
  };
}
