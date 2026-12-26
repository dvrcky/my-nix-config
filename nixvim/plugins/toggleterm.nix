{
  programs.nixvim.plugins.toggleterm = {
    enable = true;
    settings = {
      direction = "horizontal";
      size = 8;
      open_mapping = "[[<c-Space>]]";
    };
  };
}
