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


