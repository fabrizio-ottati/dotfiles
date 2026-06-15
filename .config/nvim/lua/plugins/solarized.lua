return {
  {
    "maxmx03/solarized.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Selenized: the higher-contrast sibling of Solarized.
      require("solarized").setup({ palette = "selenized" })

      -- Day/night driven by ~/.config/colormode ("dark" or "light").
      -- Selenized shares one palette; the variant follows &background.
      local colormode_file = vim.fn.expand("~/.config/colormode")
      local ok, lines = pcall(vim.fn.readfile, colormode_file)
      vim.o.background = (ok and lines[1] == "dark") and "dark" or "light"
      vim.cmd("colorscheme solarized")

      vim.api.nvim_create_user_command("Dark", function()
        vim.o.background = "dark"
        vim.cmd("colorscheme solarized")
        vim.fn.writefile({ "dark" }, colormode_file)
      end, {})
      vim.api.nvim_create_user_command("Light", function()
        vim.o.background = "light"
        vim.cmd("colorscheme solarized")
        vim.fn.writefile({ "light" }, colormode_file)
      end, {})
    end,
  },
}
