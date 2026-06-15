return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({})

      -- Day/night driven by ~/.config/colormode ("dark" or "light").
      -- dark -> tokyonight-night (default), light -> tokyonight-day.
      local colormode_file = vim.fn.expand("~/.config/colormode")
      local ok, lines = pcall(vim.fn.readfile, colormode_file)
      local dark = ok and lines[1] == "dark"
      vim.cmd("colorscheme " .. (dark and "tokyonight-night" or "tokyonight-day"))

      vim.api.nvim_create_user_command("Dark", function()
        vim.cmd("colorscheme tokyonight-night")
        vim.fn.writefile({ "dark" }, colormode_file)
      end, {})
      vim.api.nvim_create_user_command("Light", function()
        vim.cmd("colorscheme tokyonight-day")
        vim.fn.writefile({ "light" }, colormode_file)
      end, {})
    end,
  },
}
