-- Antigravity ("Onyx") theme with manual :Dark / :Light switching.
vim.o.background = "dark"
vim.cmd("colorscheme antigravity")

vim.api.nvim_create_user_command("Dark", function()
  vim.o.background = "dark"
  vim.cmd("colorscheme antigravity")
end, { desc = "Switch to Antigravity dark theme" })

vim.api.nvim_create_user_command("Light", function()
  vim.o.background = "light"
  vim.cmd("colorscheme antigravity")
end, { desc = "Switch to Antigravity light theme" })
