# Guidelines

## Commits

Follow [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/#specification).

# Configs

## Neovim

- Neovim 0.12+. All plugin choices and APIs must be compatible with 0.12+.
- `nvim-treesitter` is on the `main` branch (the 0.12 rewrite). `:TSInstall` does not exist; parsers are managed via `ensure_installed` in the plugin setup.
- Look first for nvim packages that might solve the problem, then consider adopting custom solutions.

After modifying any plugin config, run the test suite headlessly and confirm all tests pass before reporting the task complete or committing:

```bash
cd /Users/fab/.config/nvim && nvim --headless \
  -c "lua vim.notify = function(msg) io.write(msg .. '\n') io.flush() end" \
  -c "source test/run.lua" \
  -c "qa!" 2>&1
```
