return {
  {
    "yelog/i18n.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    opts = {
      locales = { "ko", "en" },
      -- adjust per project layout; first match wins
      sources = {
        "src/locales/{locales}.json",
        "src/locales/{locales}/*.json",
        "public/locales/{locales}/*.json",
      },
    },
    keys = {
      { "<leader>il", "<cmd>I18nNextLocale<cr>", desc = "i18n: cycle locale" },
      { "<leader>it", "<cmd>I18nShowTranslations<cr>", desc = "i18n: show translations" },
    },
  },
}
