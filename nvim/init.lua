-------------------------------------------------------------------------

vim.g.mapleader = " "        -- tecla Espaço como prefixo dos seus atalhos
vim.g.maplocalleader = " "

local opt = vim.opt

----------------------------------------------------------------
-- INTERFACE
----------------------------------------------------------------
opt.number = true            -- número da linha atual
opt.relativenumber = true    -- números relativos nas outras (ajuda em 5j, 12k)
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
-- ATALHOS 
----------------------------------------------------------------
local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Limpar destaque da busca" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Salvar" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Fechar janela" })

-- Navegar entre janelas com Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Janela à esquerda" })
map("n", "<C-j>", "<C-w>j", { desc = "Janela abaixo" })
map("n", "<C-k>", "<C-w>k", { desc = "Janela acima" })
map("n", "<C-l>", "<C-w>l", { desc = "Janela à direita" })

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

----------------------------------------------------------------
-- PLUGINS (gerenciador nativo: vim.pack, Neovim 0.12+)
----------------------------------------------------------------
vim.pack.add({
  'https://github.com/gbprod/nord.nvim',
})

--Theme 
require('nord').setup({})
vim.cmd.colorscheme('nord')
