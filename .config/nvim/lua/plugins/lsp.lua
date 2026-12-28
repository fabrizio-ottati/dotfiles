return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "saghen/blink.cmp",
    },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.lsp.config('*', {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
      })

      vim.lsp.config('clangd', {
        cmd = { "clangd", "--background-index", "--clang-tidy" },
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto", "mlir" },
      })

      -- rust-analyzer is provided by the rustup toolchain (via the
      -- ~/.cargo/bin/rust-analyzer proxy on PATH), not Mason, so its version
      -- always matches rustc. Install once with `rustup component add rust-analyzer`.
      vim.lsp.config('rust_analyzer', {
        cmd = { "rust-analyzer" },
      })
      vim.lsp.enable('rust_analyzer')

      require("mason").setup()

      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "clangd" },
      })
    end,
  },
}
