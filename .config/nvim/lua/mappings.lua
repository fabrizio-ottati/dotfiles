local map = vim.keymap.set

-- General
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Prevent accidental macro recording via bare `q` (which disables blink.cmp)
map("n", "q", "<Nop>", { desc = "Disable accidental macro recording" })
map("n", "<leader>q", "q", { desc = "Record macro" })

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- LSP keymaps (buffer-local, set on LspAttach in autocmds.lua):
--   gd            vim.lsp.buf.definition
--   K             vim.lsp.buf.hover
--   <leader>rn    vim.lsp.buf.rename
--   <leader>ca    vim.lsp.buf.code_action

-- Plugin-managed keys (defined in plugin spec `keys` tables):
--   <leader>e           snacks explorer toggle  (snacks.lua)
--   <leader>ff/fg/fb    snacks picker files/grep/buffers
--   <leader>ls/ws/D     snacks picker LSP symbols/diagnostics
--   <leader>gg/gf/gl/gB snacks lazygit & gitbrowse
--   <C-/>               snacks terminal toggle
--   [[ / ]]             snacks LSP reference jump

-- Switching between buffers
map("n", "<leader><leader>", "<C-^>")
