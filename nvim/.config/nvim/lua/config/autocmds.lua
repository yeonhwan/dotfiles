-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.spell = false
  end,
})

-- Reopen a snacks.image-rendered buffer (svg etc.) as editable text.
-- snacks hijacks BufReadCmd/BufWriteCmd for its image formats, so both
-- reading and writing must bypass autocmds here.
vim.api.nvim_create_user_command("ImageEdit", function()
  local file = vim.api.nvim_buf_get_name(0)
  vim.cmd("noautocmd edit! " .. vim.fn.fnameescape(file))
  local ft = vim.filetype.match({ filename = file })
  if ft then
    vim.bo.filetype = ft
  end
  vim.api.nvim_create_autocmd("BufWriteCmd", {
    buffer = 0,
    callback = function()
      vim.cmd("noautocmd write")
      vim.bo.modified = false
    end,
  })
end, { desc = "Edit image file (svg ...) as text instead of preview" })

-- vim.api.nvim_create_autocmd("BufWritePre", {
--   group = vim.api.nvim_create_augroup("TS_add_missing_imports", { clear = true }),
--   desc = "TS_add_missing_imports",
--   pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
--   callback = function()
--     vim.cmd([[TSToolsAddMissingImports]])
--     vim.cmd("write")
--   end,
-- })
