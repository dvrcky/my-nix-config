{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    theme = ./rofi-theme.rasi;
    settings = {
      terminal = "${pkgs.kitty}/bin/kitty";
    };
  };
}
