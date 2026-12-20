require('config.options')     -- primeiro: define o leader
require('plugins')            -- instala e configura os plugins
require('config.keymaps')     -- depois dos plugins (usa o fzf-lua)
require('config.autocmds')
require('config.lsp')
