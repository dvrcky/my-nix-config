{ pkgs, ... }:

let
  typst-preview-nvim = pkgs.callPackage ../../pkgs/typst-preview.nvim.nix { };
in
{
  programs.nixvim = {
    extraPlugins = [ typst-preview-nvim ];
    extraPackages = [ pkgs.poppler ];
    extraConfigLua = ''
      require("typst-preview").setup({
        preview = {
          max_width = 80,
          ppi = 144,
          position = "right",
        },
      })
    '';
  };
}
