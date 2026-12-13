-- Clear search highlights with Escape
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlight" })

-- Quick window navigation (switch between explorer and editor splits)
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- Resize splits with Ctrl + Arrow keys
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Window split management
vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split Window Vertically" })
vim.keymap.set("n", "<leader>ws", "<C-w>s", { desc = "Split Window Horizontally" })
vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Equalize Window Sizes" })
vim.keymap.set("n", "<leader>wc", "<cmd>close<cr>", { desc = "Close Current Window" })

-- Center cursor on search matches (prevents cursor from getting lost)
vim.keymap.set("n", "n", "nzzzv", { desc = "Next Search Match & Center" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev Search Match & Center" })

-- Move selected lines up/down in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })

-- Keep visual selection active when indenting
vim.keymap.set("v", "<", "<gv", { desc = "Indent Left" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent Right" })

-- Yank to system clipboard easily (Space + y in normal/visual mode)
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to System Clipboard" })

-- File, buffer, and quit utilities
vim.keymap.set("n", "<leader><BS>", "<cmd>e #<cr>", { desc = "Toggle Last Active File" })
vim.keymap.set("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })
vim.keymap.set("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })

-- Highlight yanked text briefly for visual feedback
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("HighlightYank", { clear = true }),
  callback = function()
    local hl = vim.hl or vim.highlight
    hl.on_yank({ timeout = 180 })
  end,
})

-- Auto-reload buffers modified outside Neovim when regaining focus
vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = vim.api.nvim_create_augroup("AutoChecktime", { clear = true }),
  callback = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
})

-- Show keybind reminder on startup (deferred to ensure it prints after UI draws)
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.defer_fn(function()
      vim.api.nvim_echo({
        { "Welcome! Press ", "Normal" },
        { "<Space> + ?", "WarningMsg" },
        { " to view all keybinds.", "Normal" },
      }, false, {})
    end, 50)
  end,
})
