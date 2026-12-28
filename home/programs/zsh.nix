{ config, ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "";
      plugins = [ "git" ];
    };

    shellGlobalAliases = {
      nv = "nvim";
      ls = "lsd";
      rebuild = "sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/.config/nix/my-nix-config#dvrcky";
      update = "nix flake update --flake ${config.home.homeDirectory}/.config/nix/my-nix-config && sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/.config/nix/my-nix-config#dvrcky";
    };
  };
}
