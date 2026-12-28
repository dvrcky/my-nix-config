{ ... }:

{
  programs.bat = {
    enable = true;
    config = {
      theme = "Catppuccin Mocha";
      style = "plain";
      italic-text = "always";
      pager = "less -FR";
    };
  };
}
