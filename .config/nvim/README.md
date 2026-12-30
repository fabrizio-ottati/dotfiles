# Neovim Config

Neovim 0.12+. Plugins managed by [lazy.nvim](https://github.com/folke/lazy.nvim). Leader key: `Space`.

## Dependencies

- [Neovim](https://neovim.io/) 0.12+
- [`tree-sitter-cli`](https://github.com/tree-sitter/tree-sitter) — required by nvim-treesitter (`main` branch) to compile parsers. Install via `cargo install tree-sitter-cli` or from the [GitHub releases](https://github.com/tree-sitter/tree-sitter/releases). Note: `brew install tree-sitter` installs the C library only, not the CLI.

## Plugins

### Colorscheme

- **antigravity** (`colors/antigravity.lua`) — custom theme matching the Antigravity 2.0 Onyx Dark (`#070708`) and Onyx Light (`#FFFFFF`) palettes. Defaults to dark with manual `:Dark` and `:Light` commands.

### Statusline

- **[lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)** — statusline using the custom `antigravity` theme.
- **[nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons)** — filetype icons used by lualine.

### Syntax & Highlighting

- **[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)** (`branch: main` — Neovim 0.12+ rewrite) — parser-based syntax highlighting and indentation. Installed parsers: asm, bash, c, cpp, fablang (local), llvm, lua, markdown, mlir, python, ron, rust, tablegen, toml, vim, vimdoc.
- **[rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim)** — colours nested brackets via treesitter. Loaded as a treesitter dependency.

### LSP

- **[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)** — configures language servers.
- **[mason.nvim](https://github.com/mason-org/mason.nvim)** — installs and manages LSP servers, linters, and formatters.
- **[mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim)** — bridges mason and lspconfig. Auto-installs: `pyright` (Python), `clangd` (C/C++/MLIR — extended with `--clang-tidy` and mlir filetype support).
- **`rust_analyzer`** (Rust) — provided by the `rustup` toolchain (`rustup component add rust-analyzer`) rather than Mason so its version always matches `rustc`.

### Completion

- **[blink.cmp](https://github.com/saghen/blink.cmp)** — completion engine with built-in Rust fuzzy matcher and native `vim.snippet` support. Disabled for Markdown buffers.
- Sources: LSP, file paths, snippets, and buffer text.

### Formatting

- **[conform.nvim](https://github.com/stevearc/conform.nvim)** — formats on save. Formatters: `clang-format` (C/C++), `ruff` (Python), `rustfmt` (Rust). Falls back to LSP formatting for other filetypes.

### Navigation, Terminal & QoL

- **[snacks.nvim](https://github.com/folke/snacks.nvim)** — unified quality-of-life suite:
  - **Picker & Explorer**: fuzzy finder (`files`, `grep`, `buffers`, LSP symbols, diagnostics) and sidebar file explorer (auto-closes on file open).
  - **Terminal & Git**: toggleable floating terminal, persistent `lazygit` integration, and `gitbrowse`.
  - **UI & Editor**: startup `dashboard`, `notifier`, `indent` & `scope` guides, LSP `words` reference jumping, `statuscolumn`, `input`, `bigfile`, and `quickfile`.
