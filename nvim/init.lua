-------------------------------------------------------------------------

vim.g.mapleader = " "        -- tecla Espaço como prefixo dos seus atalhos
vim.g.maplocalleader = " "

local opt = vim.opt

----------------------------------------------------------------
-- INTERFACE
----------------------------------------------------------------
opt.number = true
opt.showmode = false
opt.relativenumber = true
opt.cursorline = true        -- destaca a linha do cursor
opt.signcolumn = "yes"       -- coluna fixa para avisos/erros (evita "pulos" de texto)
opt.scrolloff = 8            -- mantém 8 linhas de margem ao rolar
opt.wrap = false             -- não quebra linhas longas
opt.termguicolors = true     -- cores de 24 bits
opt.splitright = true        -- :vsplit abre à direita
opt.splitbelow = true        -- :split abre embaixo

----------------------------------------------------------------
-- INDENTAÇÃO (2 espaços, padrão em arquivos .nix)
----------------------------------------------------------------
opt.expandtab = true         -- Tab insere espaços
opt.shiftwidth = 2           -- largura do recuo ao usar > e <
opt.tabstop = 2              -- largura visual de um Tab existente
opt.smartindent = true       -- recuo automático ao quebrar linha

----------------------------------------------------------------
-- BUSCA
----------------------------------------------------------------
opt.ignorecase = true        -- /abc encontra "ABC"...
opt.smartcase = true         -- ...exceto se você digitar maiúscula (/Abc)

----------------------------------------------------------------
-- COMPORTAMENTO
----------------------------------------------------------------
opt.mouse = "a"              -- mouse 
opt.clipboard = "unnamedplus" -- clipboard 
opt.undofile = true          -- undo
opt.updatetime = 250         -- tempo (ms) 

----------------------------------------------------------------
-- PLUGINS (gerenciador nativo: vim.pack, Neovim 0.12+)
----------------------------------------------------------------
vim.pack.add({
  'https://github.com/gbprod/nord.nvim',
  'https://github.com/ibhagwan/fzf-lua',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/folke/which-key.nvim',
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
})

--Theme 
require('nord').setup({})
vim.cmd.colorscheme('nord')
-- Fzf
require('fzf-lua').setup({})

require('lualine').setup({
  options = {
    theme = 'nord',
    globalstatus = true,           -- uma única barra embaixo, em vez de uma por janela
    section_separators = '',       -- sem as setas entre seções
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_c = { 'filename' },
    lualine_x = { 'filetype' },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
})

require('which-key').setup({
  preset = 'modern',
  delay = 300,
  spec = {
    { '<leader>f', group = 'Find' },
  },
})

require('nvim-treesitter').install({
  'lua', 'vim', 'vimdoc', 'query',
  'nix', 'bash', 'fish',
  'json', 'toml', 'yaml',
  'markdown', 'markdown_inline',
})

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
----------------------------------------------------------------
-- ATALHOS 
----------------------------------------------------------------
local map = vim.keymap.set
local fzf = require('fzf-lua')

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Close window" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>fd", fzf.diagnostics_workspace, { desc = "Project diagnostics" })

-- Navigate between windows with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window below" })
map("n", "<C-k>", "<C-w>k", { desc = "Window above" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

map("n", "<leader>ff", fzf.files,      { desc = "Find files" })
map("n", "<leader>fg", fzf.live_grep,  { desc = "Search text in project" })
map("n", "<leader>fb", fzf.buffers,    { desc = "Open buffers" })
map("n", "<leader>fo", fzf.oldfiles,   { desc = "Recent files" })
map("n", "<leader>fw", fzf.grep_cword, { desc = "Search word under cursor" })
map("n", "<leader>fr", fzf.resume,     { desc = "Resume last search" })

map("n", "<leader>?", function()
  require('which-key').show({ global = false })
end, { desc = "Buffer-local keymaps" })

----------------------------------------------------------------
-- AUTOCOMANDOS: código que roda quando um evento acontece
----------------------------------------------------------------
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Destaca brevemente o texto copiado",
  group = vim.api.nvim_create_augroup("destaque-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

----------------------------------------------------------------
-- LSP (Neovim 0.11+)
----------------------------------------------------------------
vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.git' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = { library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.config('nil_ls', {
  cmd = { 'nil' },
  filetypes = { 'nix' },
  root_markers = { 'flake.nix', '.git' },
})

vim.lsp.enable({ 'lua_ls', 'nil_ls' })

-- Error text
vim.diagnostic.config({ virtual_text = true, severity_sort = true })

