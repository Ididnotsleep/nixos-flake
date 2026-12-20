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
