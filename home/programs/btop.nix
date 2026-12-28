{ ... }:

{
  programs.btop = {
    enable = true;
    settings = {
      color_theme = "catppuccin_mocha";
      theme_background = false;
      rounded_corners = true;
      truecolor = true;
      proc_sorting = "cpu lazy";
      vim_keys = true;
    };
  };

  xdg.configFile."btop/themes/catppuccin_mocha.theme".text = ''
    # Catppuccin Mocha theme for btop
    theme[main_bg]="#1e1e2e"
    theme[main_fg]="#cdd6f4"
    theme[title]="#cdd6f4"
    theme[hi_fg]="#89b4fa"
    theme[selected_bg]="#313244"
    theme[selected_fg]="#89b4fa"
    theme[inactive_fg]="#6c7086"
    theme[graph_text]="#a6e3a1"
    theme[meter_bg]="#313244"
    theme[proc_misc]="#cba6f7"
    theme[cpu_box]="#89b4fa"
    theme[mem_box]="#a6e3a1"
    theme[net_box]="#f38ba8"
    theme[proc_box]="#cba6f7"
    theme[div_line]="#45475a"
    theme[temp_start]="#a6e3a1"
    theme[temp_mid]="#f9e2af"
    theme[temp_end]="#f38ba8"
    theme[cpu_start]="#a6e3a1"
    theme[cpu_mid]="#f9e2af"
    theme[cpu_end]="#f38ba8"
    theme[free_start]="#a6e3a1"
    theme[free_mid]="#f9e2af"
    theme[free_end]="#f38ba8"
    theme[cached_start]="#89b4fa"
    theme[cached_mid]="#74c7ec"
    theme[cached_end]="#cba6f7"
    theme[available_start]="#f9e2af"
    theme[available_mid]="#fab387"
    theme[available_end]="#f38ba8"
    theme[used_start]="#89b4fa"
    theme[used_mid]="#74c7ec"
    theme[used_end]="#cba6f7"
    theme[download_start]="#89b4fa"
    theme[download_mid]="#74c7ec"
    theme[download_end]="#cba6f7"
    theme[upload_start]="#f9e2af"
    theme[upload_mid]="#fab387"
    theme[upload_end]="#f38ba8"
    theme[process_start]="#a6e3a1"
    theme[process_mid]="#f9e2af"
    theme[process_end]="#f38ba8"
  '';
}
