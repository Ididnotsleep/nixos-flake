----------------------------------------------------------------
-- AUTOCOMANDOS: código que roda quando um evento acontece
----------------------------------------------------------------
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight yanked text",
  group = vim.api.nvim_create_augroup("destaque-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})


