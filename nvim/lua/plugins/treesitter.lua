-- lua/plugins/treesitter.lua
vim.pack.add({
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
})

require('nvim-treesitter').install({
  'lua', 'vim', 'vimdoc', 'query', 'nix', 'bash', 'fish',
  'json', 'toml', 'yaml', 'markdown', 'markdown_inline',
})

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
  callback = function(args) pcall(vim.treesitter.start, args.buf) end,
})
