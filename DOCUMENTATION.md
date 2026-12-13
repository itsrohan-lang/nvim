# Neovim Configuration Documentation

## Getting Started & Prerequisites

This configuration uses Neovim's built-in native package directory (`pack/plugins/start`) in [init.lua](file:///Users/rohan/.config/nvim/init.lua) with automatic cloning, `make` build execution where required (such as `telescope-fzf-native.nvim`), parallel background updates via `:PluginUpdate`, and unused plugin cleanup via `:PluginClean`.

### Recommended System Tools
- **macOS (Homebrew):**
  ```bash
  brew install neovim git ripgrep fd gcc make tree-sitter lazygit
  ```
- **Linux (Debian/Ubuntu):**
  ```bash
  sudo apt update && sudo apt install neovim git ripgrep fd-find build-essential gcc make
  ```
- **Terminal Font:** [Maple Mono / Maple Mono NF](https://github.com/subframe7536/maple-font) configured in your terminal emulator.

---

## Configuration Structure

- **[init.lua](file:///Users/rohan/.config/nvim/init.lua)**: Sets `<leader>` (`Space`), loads core config, bootstraps 31 native plugins into `stdpath("data") .. "/site/pack/plugins/start"`, builds native extensions (`telescope-fzf-native`, `blink.cmp` when `cargo` is available), loads `lua/plugins/*.lua`, defines `:PluginUpdate` and `:PluginClean`, and runs a non-blocking update check every 7 days.
- **[lua/config/options.lua](file:///Users/rohan/.config/nvim/lua/config/options.lua)**: Line numbers (`number`, `relativenumber`), `cursorline`, `signcolumn = "yes"`, `scrolloff = 8`, 2-space indentation, persistent `undofile`, `updatetime = 250`, `timeoutlen = 300`, `confirm`, `autoread`, `inccommand = "split"`, and `termguicolors`.
- **[lua/config/keymaps.lua](file:///Users/rohan/.config/nvim/lua/config/keymaps.lua)**: Pure Neovim shortcuts for clearing search highlights (`<Esc>`), split navigation and resizing, line movement in visual mode, persistent visual indenting, system clipboard yank, `TextYankPost` highlight, and `checktime` auto-reload.
- **[lua/plugins/ui.lua](file:///Users/rohan/.config/nvim/lua/plugins/ui.lua)**:
  - **Theme:** `ellisonleao/gruvbox.nvim` (`transparent_mode = true`, `background = "dark"`, Maple Mono italics overrides, transparent float/explorer highlights, crisp `Pmenu`, `BlinkCmp*`, Telescope, and LSP reference highlights).
  - **UI Plugins:** `dressing.nvim`, `indent-blankline.nvim` (`ibl.hooks`), `fidget.nvim`, `lualine.nvim` (custom Gruvbox Dark theme), `gitsigns.nvim`, and `bufferline.nvim`.
- **[lua/plugins/editor.lua](file:///Users/rohan/.config/nvim/lua/plugins/editor.lua)**: `nvim-autopairs`, `nvim-tree.lua` (`<leader>e`, `<leader>fE`), `telescope.nvim` + `telescope-fzf-native.nvim` (`<leader>ff`, `<leader>fg`, etc.), `grug-far.nvim` (`<leader>sR`), `diffview.nvim` (`<leader>gd`, `<leader>gh`, etc.), `which-key.nvim`, `trouble.nvim`, `toggleterm.nvim` + `lazygit`, `flash.nvim`, and `nvim-surround` (standard `ys`/`ds`/`cs`/`S`).
- **[lua/plugins/coding.lua](file:///Users/rohan/.config/nvim/lua/plugins/coding.lua)**:
  - `blink.cmp` completion with `lazydev`, LSP, `path`, `snippets` (`friendly-snippets`), `buffer`, command-line completion, rounded menus, `ghost_text`, and signature help.
  - `conform.nvim` format-on-save (`stylua`, `prettierd`/`prettier`, `black`, `shfmt`, `rustfmt`, `gofmt`/`goimports`).
  - `nvim-lint` running available linters (`ruff`, `eslint_d`, `shellcheck`, `luacheck`, `golangcilint`, `markdownlint`) only when their binaries exist in `PATH`.
- **[lua/plugins/treesitter.lua](file:///Users/rohan/.config/nvim/lua/plugins/treesitter.lua)**: `nvim-treesitter` (`main` branch) with native `vim.treesitter.start` + `indentexpr`, `nvim-ts-context-commentstring` hooked into `vim.filetype.get_option` for Neovim's built-in `gc`/`gcc`, and `nvim-treesitter-textobjects` (`main` branch) `select`/`move`/`swap` bindings.
- **[lua/plugins/lsp.lua](file:///Users/rohan/.config/nvim/lua/plugins/lsp.lua)**: `lazydev.nvim`, `vim.diagnostic.config` (rounded floats, sorted severity, signs), `LspAttach` keymaps/inlay hints/document highlighting, NixOS detection, on-demand `mason.nvim`, and conditional `vim.lsp.config`/`vim.lsp.enable` for 12 language servers.
