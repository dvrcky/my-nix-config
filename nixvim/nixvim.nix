{
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./plugins/plugins.nix
    ./keymaps.nix
  ];

  programs.nixvim = {
    enable = true;
    nixpkgs.source = pkgs.path;
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "presence.nvim" ];

    extraConfigLua = ''
      vim.filetype.add({
        extension = {
          asm = "tasm",
        },
      })
    '';

    opts = {
      clipboard = "unnamedplus";
      relativenumber = true;
      tabstop = 4;
      shiftwidth = 4;
      laststatus = 3;
      termguicolors = true;
      undofile = true;
      ignorecase = true;
      smartcase = true;
      splitright = true;
    };

    colorschemes.catppuccin.enable = true;
    defaultEditor = true;
  };
}
