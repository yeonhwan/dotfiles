return {
  --treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      fold = {
        enable = true,
      },
    },
  },
  --lsp config
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        -- rendered by tiny-inline-diagnostic instead
        virtual_text = false,
        float = {
          border = "rounded",
        },
      },
      servers = {
        emmet_language_server = {},
        -- nil comes from nixpkgs (prebuilt); mason's cargo build fails
        nil_ls = { mason = false },
      },
    },
  },
  -- luasnip
  {
    "L3MON4D3/LuaSnip",
    config = function()
      require("luasnip").filetype_extend("typescript", { "javascript" })
      require("luasnip").filetype_extend("typescriptreact", { "javascript" })
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
}
