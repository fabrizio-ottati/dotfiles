# Neovim Config

## Environment

- Neovim 0.12+. All plugin choices and APIs must be compatible with 0.12+.
- `nvim-treesitter` is on the `main` branch (the 0.12 rewrite). `:TSInstall` does not exist; parsers are managed via `ensure_installed` in the plugin setup.

## Guidelines

- Avoid patches and shims. Always prefer native options exposed by the plugin before working around missing behaviour.
- When adding or modifying plugins, verify compatibility with Neovim 0.12+.

## Workflow

Never modify files or create commits without first drafting a plan and getting explicit approval.

After modifying any plugin config, run the test suite headlessly and confirm all tests pass before reporting the task complete or committing:

```bash
cd /Users/fab/.config/nvim && nvim --headless \
  -c "lua vim.notify = function(msg) io.write(msg .. '\n') io.flush() end" \
  -c "source test/run.lua" \
  -c "qa!" 2>&1
```

## Commit style

Follow [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/#specification).
