# Custom Neovim Configuration

A lean, idiomatic Neovim configuration built on Neovim's native `pack` package manager, native LSP (`vim.lsp.config` / `vim.lsp.enable`), Treesitter (`main` branch), and a cohesive **Gruvbox Dark** transparent UI tuned for **Maple Mono**.

* **Leader Key:** `Space` (`<leader>`)

> [!NOTE]
> For prerequisites, installation steps, `:PluginUpdate` / `:PluginClean`, and a module-by-module guide, see **[Documentation](DOCUMENTATION.md)**.

---

## Window & Buffer Navigation
| Keybind | Action | Description |
|---|---|---|
| `Ctrl + h/j/k/l` | **Navigate Splits** | Move focus between editor windows |
| `Ctrl + Arrow` | **Resize Split** | Resize window height/width |
| `<leader>wv` / `<leader>ws` | **Split Window** | Vertical (`wv`) or horizontal (`ws`) split |
| `<leader>we` / `<leader>wc` | **Equalize / Close** | Equalize splits or close current split |
| `Shift + h` / `Shift + l` | **Prev / Next Buffer** | Cycle open buffers in the tabline |
| `<leader>bd` | **Delete Buffer** | Close current buffer |
| `<leader><BS>` | **Last File** | Toggle between last two active buffers |

---

## Core Editing & Motion
| Keybind | Action | Description |
|---|---|---|
| `Esc` | **Clear Highlight** | Clear active search highlights (`:nohlsearch`) |
| `n` / `N` | **Search & Center** | Jump to next/previous match and center cursor |
| `J` / `K` (Visual) | **Move Lines** | Move selected lines down/up with auto-indent |
| `<` / `>` (Visual) | **Indent** | Indent selection and keep visual highlight |
| `<leader>y` | **System Yank** | Yank to OS clipboard |
| `<leader>fn` | **New File** | Open an empty buffer |
| `<leader>qq` | **Quit All** | Exit all Neovim windows |
| `s` / `S` | **Flash Jump / Treesitter** | Jump rapidly with `flash.nvim` |
| `ys` / `ds` / `cs` / `S` | **Surround** | Standard `nvim-surround` operations |
| `gc` / `gcc` | **Comment** | Native Neovim commenting with JSX/TSX context awareness |

---

## Treesitter Selection & Textobjects
| Keybind | Action | Description |
|---|---|---|
| `an` / `in` (Visual) | **Node Selection** | Neovim built-in parent/child Treesitter node selection |
| `af` / `if` | **Function Textobject** | Select around / inside function |
| `ac` / `ic` | **Class Textobject** | Select around / inside class |
| `aa` / `ia` | **Argument Textobject** | Select around / inside parameter |
| `ai` / `ii` | **Conditional Textobject** | Select around / inside conditional |
| `al` / `il` | **Loop Textobject** | Select around / inside loop |
| `]f` / `[f` (`]F` / `[F`) | **Jump Function** | Jump to next/prev function start (or end) |
| `]m` / `[m` (`]M` / `[M`) | **Jump Class** | Jump to next/prev class start (or end) |
| `]a` / `[a` | **Jump Argument** | Jump to next/prev parameter |
| `<leader>cp` / `<leader>cP` | **Swap Parameter** | Swap current parameter with next/previous |

---

## Sidebar Explorer & Telescope
| Keybind | Action | Description |
|---|---|---|
| `<leader>e` | **Sidebar Explorer** | Open/close left sidebar (`nvim-tree`) & reveal current file |
| `<leader>fE` | **Focus in Sidebar** | Jump to & highlight current file in open sidebar |
| `<leader>ff` | **Find Files** | Fuzzy-find project files via Telescope (`fzf-native`) |
| `<leader>fr` | **Recent Files** | Search recently opened files |
| `<leader>fg` | **Live Grep** | Search text across workspace |
| `<leader>sw` | **Search Word** | Grep word under cursor |
| `<leader>fb` | **Find Buffers** | Switch open buffers |
| `<leader>fh` / `<leader>?` | **Help / Keymaps** | Search help tags or keymaps |
| `<leader>sr` | **Resume Search** | Reopen last Telescope picker |
| `<leader>sR` | **Search & Replace** | Workspace-wide regex find & replace (`grug-far.nvim`) |
| `<leader>sd` | **Search Diagnostics** | Search workspace diagnostics |
| `<leader>ss` / `<leader>sS` | **LSP Symbols** | Search document or workspace symbols |

---

## LSP, Formatting, Linting & Trouble
| Keybind | Action | Description |
|---|---|---|
| `gd` / `gD` | **Go To** | Definition / declaration |
| `grn` / `gra` / `grr` / `gri` / `grt` / `gO` | **Native LSP** | Built-in Neovim rename, action, refs, impl, type, symbols |
| `K` | **Hover Docs** | Rounded floating documentation popup |
| `<leader>ca` / `<leader>cr` | **Code Action / Rename** | Trigger code actions or rename symbol |
| `<leader>cd` / `[d` / `]d` | **Diagnostics** | Open line diagnostic float or jump prev/next |
| `<leader>th` | **Inlay Hints** | Toggle buffer LSP inlay hints |
| `<leader>cf` / `:Format` | **Format** | Format via `conform.nvim` (also runs on save) |
| `<leader>cL` | **Lint** | Run available `nvim-lint` linters (also runs automatically) |
| `<leader>xx` / `<leader>xX` | **Trouble** | Toggle workspace or buffer diagnostics panel |
| `<leader>cs` / `<leader>cl` | **Trouble Symbols / LSP** | Toggle symbol outline or LSP references sidebar |

---

## Git & Terminal
| Keybind | Action | Description |
|---|---|---|
| `]c` / `[c` | **Git Hunk** | Jump to next/previous changed hunk |
| `<leader>hs` / `<leader>hr` / `<leader>hp` | **Hunk Actions** | Stage, reset, or preview hunk |
| `<leader>hb` / `<leader>tb` / `<leader>hd` | **Blame / Diff** | Blame line, toggle inline blame, or diff index |
| `<leader>gg` | **Lazygit** | Open floating `lazygit` terminal |
| `<leader>gd` / `<leader>gD` | **Diffview Open / Close** | Side-by-side git diff & merge conflict view (`diffview.nvim`) |
| `<leader>gh` / `<leader>gH` | **File / Repo History** | Browse commit history for current file or repo (`diffview.nvim`) |
| `<leader>gs` / `<leader>gc` | **Git Telescope** | Browse `git_status` or `git_commits` |
| `<C-\>` or `<leader>tt` | **Terminal** | Toggle floating terminal (`toggleterm.nvim`) |

---

## NixOS Support
On NixOS (`/etc/os-release` matching `ID=nixos`), Mason is automatically disabled so globally installed Nix LSPs, formatters, and linters are used directly.
