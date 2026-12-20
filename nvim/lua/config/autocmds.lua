local hl_group = vim.api.nvim_create_augroup("destaque-yank", { clear = true })

if vim.hl.hl_op then
  -- Neovim 0.13+: hl_op e o evento TextPutPost existem
  vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight yanked text",
    group = hl_group,
    callback = function()
      vim.hl.hl_op({ higroup = "IncSearch", timeout = 200 })
    end,
  })

  vim.api.nvim_create_autocmd("TextPutPost", {
    desc = "Highlight pasted text",
    group = hl_group,
    callback = function()
      vim.hl.hl_op({ higroup = "Visual", timeout = 300 })
    end,
  })
else
  -- Versões antigas: só o destaque de cópia
  vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight yanked text",
    group = hl_group,
    callback = function()
      vim.hl.on_yank()
    end,
  })
end



