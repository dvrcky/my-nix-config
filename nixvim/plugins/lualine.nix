{
  programs.nixvim.plugins.lualine = {
    enable = true;
    settings.options.globalstatus = true;

    # +------line-------------------------------------------+
    # | A | B | C                             X | Y | Z |
    # +-------------------------------------------------+

    settings.sections = {
      lualine_a = [ "mode" ];
      lualine_b = [ "branch" ];
      lualine_c = [
        "filename"
        "diff"
      ];

      lualine_x = [
        "diagnostics"

        # Show active language server
        {
          __unkeyed-1.__raw = ''
            function()
                local msg = ""
                local buf_ft = vim.bo.filetype
                local clients = vim.lsp.get_clients({ bufnr = 0 })
                for _, client in ipairs(clients) do
                    local filetypes = client.config.filetypes
                    if filetypes and vim.tbl_contains(filetypes, buf_ft) then
                        return client.name
                    end
                end
                return msg
            end
          '';
          icon = " ";
        }
        "encoding"
        "fileformat"
        "filetype"
      ];
    };
  };
}
