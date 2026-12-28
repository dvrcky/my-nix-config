{
  lib,
  vimUtils,
  fetchFromGitHub,
}:

vimUtils.buildVimPlugin {
  pname = "typst-preview.nvim";
  version = "unstable-2026-12-22";
  src = fetchFromGitHub {
    owner = "al-kot";
    repo = "typst-preview.nvim";
    rev = "4c88a9d5b49119b2a1927aaca1dd09f90cfb0638";
    hash = "sha256-nGE8dubYYrhkmEnkoFBOW8+EDgzStLmFx+kRczcDXag=";
  };
  meta = {
    description = "Typst preview plugin for Neovim";
    homepage = "https://github.com/al-kot/typst-preview.nvim";
    license = lib.licenses.mit;
  };
}
