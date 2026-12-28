{
  programs.nixvim.plugins = {
    treesitter = {
      enable = true;
      nixvimInjections = true;
      settings.indent.enable = true;
    };

    hmts.enable = true;

    lspkind = {
      enable = true;
      settings.cmp = {
        enable = true;
        menu = {
          nvim_lsp = "[LSP]";
          nvim_lua = "[api]";
          path = "[path]";
          luasnip = "[snip]";
          buffer = "[buffer]";
          cmp_tabby = "[Tabby]";
        };
      };
    };

    lsp = {
      enable = true;
      servers = {
        html.enable = true;
        quick_lint_js.enable = true;
        clangd.enable = true;
        cmake.enable = true;
        omnisharp.enable = true;
        rust_analyzer = {
          enable = true;
          installRustc = false;
          installCargo = false;
        };
        pyright.enable = true;
        nixd.enable = true;
      };
    };
  };

  programs.nixvim.extraConfigLua = ''
    local border = "rounded"

    vim.lsp.config("*", {
      handlers = {
        ["textDocument/hover"] = function(err, result, ctx, config)
          return vim.lsp.handlers.hover(
            err,
            result,
            ctx,
            vim.tbl_extend("force", config or {}, { border = border })
          )
        end,
        ["textDocument/signatureHelp"] = function(err, result, ctx, config)
          return vim.lsp.handlers.signature_help(
            err,
            result,
            ctx,
            vim.tbl_extend("force", config or {}, { border = border })
          )
        end,
      },
    })

    vim.diagnostic.config({
      float = { border = border },
    })
  '';
}
