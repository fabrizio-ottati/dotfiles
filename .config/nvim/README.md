# Neovim Config

Neovim 0.12+. Plugins managed by [lazy.nvim](https://github.com/folke/lazy.nvim). Leader key: `Space`.

## Dependencies

- [Neovim](https://neovim.io/) 0.12+
- [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter) — required by nvim-treesitter (`main` branch) to compile parsers. Install via `cargo install tree-sitter-cli` or from the [GitHub releases](https://github.com/tree-sitter/tree-sitter/releases). Note: `brew install tree-sitter` installs the C library only, not the CLI.

## Plugins

### Colorscheme

- **antigravity** (`colors/antigravity.lua`) — custom theme matching the Antigravity 2.0 Onyx Dark (`#070708`) and Onyx Light (`#FFFFFF`) palettes. Driven by `~/.config/colormode` with `:Dark` and `:Light` commands.

### Statusline

- **[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)** — statusline using the custom `antigravity` theme.
- **[nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)** — filetype icons used by lualine.

### Syntax & Highlighting

- **[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)** (`branch: main` — Neovim 0.12+ rewrite) — parser-based syntax highlighting and indentation. Installed parsers: lua, vim, vimdoc, python, c, cpp, bash, llvm, mlir, tablegen.
- **[rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim)** — colours nested brackets via treesitter. Loaded as a treesitter dependency.

### LSP

- **[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)** — configures language servers.
- **[mason.nvim](https://github.com/williamboman/mason.nvim)** — installs and manages LSP servers, linters, and formatters.
- **[mason-lspconfig.nvim](https://github.com/williamboman/mason-lspconfig.nvim)** — bridges mason and lspconfig. Auto-installs: `pyright` (Python), `rust_analyzer` (Rust), `clangd` (C/C++/MLIR — extended with `--mlir-tidy` and mlir filetype support).

### Completion

- **[nvim-cmp](https://github.com/hrsh7th/nvim-cmp)** — completion engine.
- **[LuaSnip](https://github.com/L3MON4D3/LuaSnip)** — snippet engine integrated with nvim-cmp.
- Sources in priority order: LSP → snippets → buffer text → file paths.

### Formatting

- **[conform.nvim](https://github.com/stevearc/conform.nvim)** — formats on save. Formatters: `clang-format` (C/C++), `ruff` (Python). Falls back to LSP formatting for other filetypes.

### Navigation, Terminal & QoL

- **[snacks.nvim](https://github.com/folke/snacks.nvim)** — unified quality-of-life suite:
  - **Picker & Explorer**: fuzzy finder (`files`, `grep`, `buffers`, LSP symbols, diagnostics) and sidebar file explorer (auto-closes on file open).
  - **Terminal & Git**: toggleable floating terminal, persistent `lazygit` integration, and `gitbrowse`.
  - **UI & Editor**: startup `dashboard`, `notifier`, `indent` & `scope` guides, LSP `words` reference jumping, `statuscolumn`, `input`, `bigfile`, and `quickfile`.
