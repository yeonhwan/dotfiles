return {
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "BufRead package.json",
    opts = {
      hide_up_to_date = true,
      notifications = false,
    },
    keys = {
      {
        "<leader>np",
        function()
          require("package-info").toggle()
        end,
        desc = "Toggle package versions",
      },
      {
        "<leader>nu",
        function()
          require("package-info").update()
        end,
        desc = "Update package on line",
      },
      {
        "<leader>nc",
        function()
          require("package-info").change_version()
        end,
        desc = "Change package version",
      },
    },
  },
}
