-- Disable built-in netrw so it doesn't show up when opening a directory
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Authentic Gruvbox Dark palette
local gruvbox = {
  bg0_hard = "#1d2021",
  bg0      = "#282828",
  bg0_soft = "#32302f",
  bg1      = "#3c3836",
  bg2      = "#504945",
  bg3      = "#665c54",
  bg4      = "#7c6f64",
  gray     = "#928374",
  fg4      = "#a89984",
  fg3      = "#bdae93",
  fg2      = "#d5c4a1",
  fg1      = "#ebdbb2",
  fg0      = "#fbf1c7",
  red      = "#fb4934",
  green    = "#b8bb26",
  yellow   = "#fabd2f",
  blue     = "#83a598",
  purple   = "#d3869b",
  aqua     = "#8ec07c",
  orange   = "#fe8019",
}

-- Configure Gruvbox Dark Colorscheme
vim.o.background = "dark"
require("gruvbox").setup({
  terminal_colors = true,
  undercurl = true,
  underline = true,
  bold = true,
  italic = {
    strings = false,
    emphasis = true,
    comments = true,
    operators = false,
    folds = true,
  },
  strikethrough = true,
  invert_selection = false,
  invert_signs = false,
  invert_tabline = false,
  inverse = true,
  contrast = "", -- "", "hard", or "soft"
  palette_overrides = {},
  overrides = {
    -- Preserve Gruvbox colors while keeping Maple Mono cursive italics
    Keyword = { fg = gruvbox.red, italic = true },
    Conditional = { fg = gruvbox.red, italic = true },
    Repeat = { fg = gruvbox.red, italic = true },
    Function = { fg = gruvbox.green, bold = true, italic = true },
    ["@keyword"] = { fg = gruvbox.red, italic = true },
    ["@keyword.conditional"] = { fg = gruvbox.red, italic = true },
    ["@keyword.repeat"] = { fg = gruvbox.red, italic = true },
    ["@keyword.return"] = { fg = gruvbox.red, italic = true },
    ["@function"] = { fg = gruvbox.green, bold = true, italic = true },
    ["@function.method"] = { fg = gruvbox.green, bold = true, italic = true },

    -- Transparent UI & floating window borders
    SignColumn = { bg = "NONE" },
    FoldColumn = { bg = "NONE" },
    NormalFloat = { fg = gruvbox.fg1, bg = "NONE" },
    FloatBorder = { fg = gruvbox.bg4, bg = "NONE" },

    -- Completion popup menu readability over transparent terminal background
    Pmenu = { fg = gruvbox.fg1, bg = gruvbox.bg0 },
    PmenuSel = { fg = gruvbox.fg0, bg = gruvbox.bg2, bold = true },
    PmenuSbar = { bg = gruvbox.bg1 },
    PmenuThumb = { bg = gruvbox.bg3 },

    -- Telescope Gruvbox highlights
    TelescopeNormal = { bg = "NONE" },
    TelescopeBorder = { fg = gruvbox.bg3, bg = "NONE" },
    TelescopePromptNormal = { bg = "NONE" },
    TelescopePromptBorder = { fg = gruvbox.orange, bg = "NONE" },
    TelescopePromptTitle = { fg = gruvbox.bg0_hard, bg = gruvbox.orange, bold = true },
    TelescopeResultsTitle = { fg = gruvbox.bg0_hard, bg = gruvbox.yellow, bold = true },
    TelescopePreviewTitle = { fg = gruvbox.bg0_hard, bg = gruvbox.green, bold = true },
    TelescopePromptPrefix = { fg = gruvbox.orange, bold = true },
    TelescopeSelection = { bg = gruvbox.bg1, fg = gruvbox.fg0, bold = true },
    TelescopeSelectionCaret = { fg = gruvbox.orange, bold = true },
    TelescopeMatching = { fg = gruvbox.yellow, bold = true },

    -- LSP document references
    LspReferenceText = { bg = gruvbox.bg1 },
    LspReferenceRead = { bg = gruvbox.bg1 },
    LspReferenceWrite = { bg = gruvbox.bg2, bold = true },

    -- Blink completion & documentation menus
    BlinkCmpMenu = { fg = gruvbox.fg1, bg = gruvbox.bg0 },
    BlinkCmpMenuBorder = { fg = gruvbox.bg4, bg = "NONE" },
    BlinkCmpMenuSelection = { fg = gruvbox.fg0, bg = gruvbox.bg2, bold = true },
    BlinkCmpLabelMatch = { fg = gruvbox.yellow, bold = true },
    BlinkCmpKind = { fg = gruvbox.blue },
    BlinkCmpDoc = { fg = gruvbox.fg1, bg = gruvbox.bg0_hard },
    BlinkCmpDocBorder = { fg = gruvbox.bg4, bg = "NONE" },
    BlinkCmpSignatureHelp = { fg = gruvbox.fg1, bg = gruvbox.bg0_hard },
    BlinkCmpSignatureHelpBorder = { fg = gruvbox.bg4, bg = "NONE" },

    -- Sidebar file explorer (nvim-tree.lua)
    NvimTreeNormal = { fg = gruvbox.fg1, bg = "NONE" },
    NvimTreeNormalNC = { fg = gruvbox.fg1, bg = "NONE" },
    NvimTreeEndOfBuffer = { fg = gruvbox.bg0, bg = "NONE" },
    NvimTreeWinSeparator = { fg = gruvbox.bg2, bg = "NONE" },
    NvimTreeRootFolder = { fg = gruvbox.orange, bold = true },
    NvimTreeFolderName = { fg = gruvbox.blue },
    NvimTreeOpenedFolderName = { fg = gruvbox.blue, bold = true },
    NvimTreeFolderIcon = { fg = gruvbox.yellow },
    NvimTreeIndentMarker = { fg = gruvbox.bg2 },
    NvimTreeGitDirty = { fg = gruvbox.yellow },
    NvimTreeGitNew = { fg = gruvbox.green },
    NvimTreeGitDeleted = { fg = gruvbox.red },
  },
  dim_inactive = false,
  transparent_mode = true,
})
vim.cmd.colorscheme("gruvbox")

-- Configure Beautiful UI Prompts (dressing.nvim)
require("dressing").setup({
  input = {
    enabled = true,
    default_prompt = "➤ ",
    border = "rounded",
    relative = "editor",
    prefer_width = 40,
  },
  select = {
    enabled = true,
    backend = { "telescope", "builtin" },
  },
})

-- Configure Indent Guides (indent-blankline.nvim)
local ibl_hooks = require("ibl.hooks")
ibl_hooks.register(ibl_hooks.type.HIGHLIGHT_SETUP, function()
  vim.api.nvim_set_hl(0, "IblIndent", { fg = gruvbox.bg1 })
  vim.api.nvim_set_hl(0, "IblScope", { fg = gruvbox.gray })
end)
require("ibl").setup({
  indent = { char = "│" },
  scope = { enabled = true, show_start = false, show_end = false },
})

-- Configure LSP Progress Spinner (fidget.nvim)
require("fidget").setup({
  notification = {
    window = {
      winblend = 0,
    },
  },
})

-- Configure Statusline (Gruvbox Dark Theme)
local gruvbox_lualine_theme = {
  normal = {
    a = { bg = gruvbox.orange, fg = gruvbox.bg0_hard, gui = "bold" },
    b = { bg = gruvbox.bg2, fg = gruvbox.fg1 },
    c = { bg = gruvbox.bg0, fg = gruvbox.fg4 },
  },
  insert = {
    a = { bg = gruvbox.green, fg = gruvbox.bg0_hard, gui = "bold" },
  },
  visual = {
    a = { bg = gruvbox.purple, fg = gruvbox.bg0_hard, gui = "bold" },
  },
  replace = {
    a = { bg = gruvbox.red, fg = gruvbox.bg0_hard, gui = "bold" },
  },
  command = {
    a = { bg = gruvbox.yellow, fg = gruvbox.bg0_hard, gui = "bold" },
  },
  inactive = {
    a = { bg = gruvbox.bg0_hard, fg = gruvbox.gray },
    b = { bg = gruvbox.bg0_hard, fg = gruvbox.gray },
    c = { bg = gruvbox.bg0_hard, fg = gruvbox.gray },
  },
}

require("lualine").setup({
  options = {
    theme = gruvbox_lualine_theme,
    globalstatus = true,
    component_separators = { left = "│", right = "│" },
    section_separators = { left = "", right = "" },
    disabled_filetypes = {
      statusline = {},
    },
  },
  sections = {
    lualine_a = { { "mode", icon = "" } },
    lualine_b = {
      { "branch", icon = "", color = { fg = gruvbox.purple, gui = "bold" } },
      {
        "diff",
        diff_color = {
          added = { fg = gruvbox.green },
          modified = { fg = gruvbox.yellow },
          removed = { fg = gruvbox.red },
        },
      },
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        symbols = { error = " ", warn = " ", info = " ", hint = "󰌵 " },
        diagnostics_color = {
          error = { fg = gruvbox.red },
          warn = { fg = gruvbox.yellow },
          info = { fg = gruvbox.blue },
          hint = { fg = gruvbox.aqua },
        },
      },
    },
    lualine_c = { { "filename", path = 1, color = { fg = gruvbox.fg1, gui = "bold" } } },
    lualine_x = {
      {
        function()
          local clients = vim.lsp.get_clients({ bufnr = 0 })
          if #clients == 0 then return "" end
          local names = {}
          for _, c in ipairs(clients) do table.insert(names, c.name) end
          return " " .. table.concat(names, ", ")
        end,
        color = { fg = gruvbox.aqua, gui = "bold" },
      },
      { "filetype", color = { fg = gruvbox.orange } },
    },
    lualine_y = { { "progress", color = { fg = gruvbox.yellow } } },
    lualine_z = { { "location", icon = "", color = { bg = gruvbox.orange, fg = gruvbox.bg0_hard, gui = "bold" } } },
  },
})

-- Configure Git Gutter Indicators (gitsigns.nvim)
require("gitsigns").setup({
  signs = {
    add          = { text = "▎" },
    change       = { text = "▎" },
    delete       = { text = "" },
    topdelete    = { text = "" },
    changedelete = { text = "░" },
    untracked    = { text = "▎" },
  },
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map("n", "]c", function()
      if vim.wo.diff then return "]c" end
      vim.schedule(function() gs.next_hunk() end)
      return "<Ignore>"
    end, { expr = true, desc = "Next Git Hunk" })

    map("n", "[c", function()
      if vim.wo.diff then return "[c" end
      vim.schedule(function() gs.prev_hunk() end)
      return "<Ignore>"
    end, { expr = true, desc = "Prev Git Hunk" })

    -- Actions
    map("n", "<leader>hs", gs.stage_hunk, { desc = "Stage Hunk" })
    map("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Hunk" })
    map("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Stage Hunk (Visual)" })
    map("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Reset Hunk (Visual)" })
    map("n", "<leader>hS", gs.stage_buffer, { desc = "Stage Buffer" })
    map("n", "<leader>hu", gs.undo_stage_hunk, { desc = "Undo Stage Hunk" })
    map("n", "<leader>hR", gs.reset_buffer, { desc = "Reset Buffer" })
    map("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Hunk Inline" })
    map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, { desc = "Blame Line" })
    map("n", "<leader>tb", gs.toggle_current_line_blame, { desc = "Toggle Git Blame Line" })
    map("n", "<leader>hd", gs.diffthis, { desc = "Diff Against Index" })
    map("n", "<leader>hD", function() gs.diffthis("~") end, { desc = "Diff Against Last Commit" })
    map("n", "<leader>td", gs.toggle_deleted, { desc = "Toggle Git Deleted Lines" })

    -- Text object
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Select Git Hunk" })
  end,
})

-- Configure Tabline/Bufferline (bufferline.nvim)
local bufferline_highlights = {
  fill = { bg = "NONE" },
  background = { fg = gruvbox.gray, bg = "NONE" },
  buffer_visible = { fg = gruvbox.fg4, bg = "NONE" },
  buffer_selected = { fg = gruvbox.fg0, bg = "NONE", bold = true, italic = false },
  tab = { fg = gruvbox.gray, bg = "NONE" },
  tab_selected = { fg = gruvbox.fg0, bg = "NONE", bold = true },
  tab_separator = { fg = gruvbox.bg2, bg = "NONE" },
  tab_separator_selected = { fg = gruvbox.orange, bg = "NONE" },
  tab_close = { fg = gruvbox.gray, bg = "NONE" },
  close_button = { fg = gruvbox.gray, bg = "NONE" },
  close_button_visible = { fg = gruvbox.fg4, bg = "NONE" },
  close_button_selected = { fg = gruvbox.red, bg = "NONE" },
  indicator_visible = { fg = gruvbox.bg3, bg = "NONE" },
  indicator_selected = { fg = gruvbox.orange, bg = "NONE" },
  separator = { fg = gruvbox.bg2, bg = "NONE" },
  separator_visible = { fg = gruvbox.bg2, bg = "NONE" },
  separator_selected = { fg = gruvbox.bg2, bg = "NONE" },
  modified = { fg = gruvbox.yellow, bg = "NONE" },
  modified_visible = { fg = gruvbox.yellow, bg = "NONE" },
  modified_selected = { fg = gruvbox.orange, bg = "NONE" },
  duplicate = { fg = gruvbox.gray, bg = "NONE", italic = true },
  duplicate_visible = { fg = gruvbox.fg4, bg = "NONE", italic = true },
  duplicate_selected = { fg = gruvbox.fg2, bg = "NONE", italic = true },
  numbers = { fg = gruvbox.gray, bg = "NONE" },
  numbers_visible = { fg = gruvbox.fg4, bg = "NONE" },
  numbers_selected = { fg = gruvbox.orange, bg = "NONE", bold = true },
  diagnostic = { fg = gruvbox.gray, bg = "NONE" },
  diagnostic_visible = { fg = gruvbox.fg4, bg = "NONE" },
  diagnostic_selected = { fg = gruvbox.fg0, bg = "NONE", bold = true },
  pick = { fg = gruvbox.red, bg = "NONE", bold = true },
  pick_visible = { fg = gruvbox.red, bg = "NONE", bold = true },
  pick_selected = { fg = gruvbox.red, bg = "NONE", bold = true },
  offset_separator = { fg = gruvbox.bg2, bg = "NONE" },
}

local bufferline_diagnostic_colors = {
  hint = gruvbox.aqua,
  info = gruvbox.blue,
  warning = gruvbox.yellow,
  error = gruvbox.red,
}
for level, color in pairs(bufferline_diagnostic_colors) do
  for _, prefix in ipairs({ level, level .. "_diagnostic" }) do
    bufferline_highlights[prefix] = { fg = color, bg = "NONE" }
    bufferline_highlights[prefix .. "_visible"] = { fg = color, bg = "NONE" }
    bufferline_highlights[prefix .. "_selected"] = { fg = color, bg = "NONE", bold = true, italic = false }
  end
end

require("bufferline").setup({
  options = {
    diagnostics = "nvim_lsp",
    always_show_bufferline = true,
    show_buffer_close_icons = true,
    show_close_icon = true,
    themable = true,
    offsets = {
      {
        filetype = "NvimTree",
        text = "Explorer",
        highlight = "NvimTreeRootFolder",
        text_align = "left",
        separator = true,
      },
    },
  },
  highlights = bufferline_highlights,
})

-- Buffer Navigation Keymaps
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete Buffer" })


