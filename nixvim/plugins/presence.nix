{
  programs.nixvim.plugins.presence = {
    enable = true;
    settings = {
      auto_update = true;
      neovim_image_text = "Neovim";
      main_image = "neovim";
      editing_text = "Editing %s";
      file_explorer_text = "Browsing %s";
      reading_text = "Reading %s";
      workspace_text = "Working on %s";
      line_number_text = "Line %s of %s";
      enable_line_number = true;
    };
  };
}
