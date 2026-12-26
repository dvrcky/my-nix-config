{ pkgs, ... }:
let
  typst-preview-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "typst-preview.nvim";
    version = "unstable-2026-12-22";
    src = pkgs.fetchFromGitHub {
      owner = "al-kot";
      repo = "typst-preview.nvim";
      rev = "4c88a9d5b49119b2a1927aaca1dd09f90cfb0638";
      hash = "sha256-nGE8dubYYrhkmEnkoFBOW8+EDgzStLmFx+kRczcDXag=";
    };
  };
in
{
  programs.nixvim = {
    extraPlugins = [ typst-preview-nvim ];
    extraPackages = [
      pkgs.typst
      pkgs.poppler
    ];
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
