{ pkgs, ... }:

let
  catppuccin-mocha = pkgs.catppuccin-gtk.override {
    accents = [ "blue" ];
    variant = "mocha";
  };
in
{
  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-mocha-blue-standard";
      package = catppuccin-mocha;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11;
    };
  };

  fonts.fontconfig.enable = true;
}
