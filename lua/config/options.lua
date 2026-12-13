-- Configure basic Neovim options
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.cursorline = true -- Highlight the active cursor line
vim.opt.signcolumn = "yes" -- Keep sign column open to prevent horizontal text shifts
vim.opt.splitright = true -- Vertical splits to the right
vim.opt.splitbelow = true -- Horizontal splits below
vim.opt.scrolloff = 8 -- Keep minimum context lines above and below cursor
vim.opt.sidescrolloff = 8 -- Keep minimum context columns left and right of cursor
vim.opt.wrap = false -- Do not wrap long lines visually

-- Indentation
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.shiftwidth = 2 -- Size of an indent (2 spaces)
vim.opt.tabstop = 2 -- Number of spaces tabs count for
vim.opt.softtabstop = 2 -- Number of spaces soft tabs count for
vim.opt.smartindent = true -- Insert indents automatically

-- Persistence & responsiveness
vim.opt.undofile = true -- Persist undo history across sessions
vim.opt.swapfile = false -- Disable swapfiles in favor of persistent undo
vim.opt.backup = false -- Disable backup files
vim.opt.updatetime = 250 -- Faster CursorHold and gitsigns updates
vim.opt.timeoutlen = 300 -- Snappier key sequence and which-key popup response
vim.opt.confirm = true -- Prompt to save unsaved changes before closing
vim.opt.autoread = true -- Reload files changed outside Neovim

-- Search & UI
vim.opt.termguicolors = true -- True color support
vim.opt.ignorecase = true -- Ignore case in search patterns
vim.opt.smartcase = true -- Override ignorecase if search contains capitals
vim.opt.inccommand = "split" -- Live preview substitutions in a split window
vim.opt.pumheight = 10 -- Maximum completion menu height
