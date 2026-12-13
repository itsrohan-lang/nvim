-- Configure Treesitter (main branch API + native Neovim 0.12+/0.13 integration)
local ok_ts, ts = pcall(require, "nvim-treesitter")
if ok_ts then
  local ensure_installed = {
    "lua",
    "vim",
    "vimdoc",
    "query",
    "regex",
    "markdown",
    "markdown_inline",
  }

  ts.setup({})

  -- Install baseline parsers only when missing and tree-sitter CLI is present
  if type(ts.get_installed) == "function" and type(ts.install) == "function" and vim.fn.executable("tree-sitter") == 1 then
    local installed = ts.get_installed()
    local missing = vim.tbl_filter(function(lang)
      return not vim.list_contains(installed, lang)
    end, ensure_installed)
    if #missing > 0 then
      ts.install(missing)
    end
  end

  local has_ts_indent = type(ts.indentexpr) == "function"
  vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true }),
    callback = function(args)
      if pcall(vim.treesitter.start, args.buf) and has_ts_indent then
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    end,
  })
end

-- Context-aware commenting (JSX/TSX/HTML/Markdown) for Neovim's built-in gc/gcc
local ok_ctx, ctx_comment = pcall(require, "ts_context_commentstring")
if ok_ctx then
  ctx_comment.setup({ enable_autocmd = false })
  local orig_get_option = vim.filetype.get_option
  vim.filetype.get_option = function(filetype, option)
    if option == "commentstring" then
      local ok_calc, cs = pcall(require("ts_context_commentstring.internal").calculate_commentstring)
      if ok_calc and cs then
        return cs
      end
    end
    return orig_get_option(filetype, option)
  end
end

-- Neovim-standard Treesitter textobjects (select, move, swap)
-- Note: Neovim 0.12+/0.13 also includes built-in visual node selection via `an` / `in`.
local ok_to, textobjects = pcall(require, "nvim-treesitter-textobjects")
if ok_to then
  textobjects.setup({
    select = {
      lookahead = true,
      selection_modes = {
        ["@parameter.outer"] = "v",
        ["@function.outer"] = "V",
        ["@class.outer"] = "<c-v>",
      },
      include_surrounding_whitespace = false,
    },
    move = {
      set_jumps = true,
    },
  })

  local ok_select, ts_select = pcall(require, "nvim-treesitter-textobjects.select")
  if ok_select then
    local select_maps = {
      af = { "@function.outer", "Select Outer Function" },
      ["if"] = { "@function.inner", "Select Inner Function" },
      ac = { "@class.outer", "Select Outer Class" },
      ic = { "@class.inner", "Select Inner Class" },
      aa = { "@parameter.outer", "Select Outer Argument" },
      ia = { "@parameter.inner", "Select Inner Argument" },
      ai = { "@conditional.outer", "Select Outer Conditional" },
      ii = { "@conditional.inner", "Select Inner Conditional" },
      al = { "@loop.outer", "Select Outer Loop" },
      il = { "@loop.inner", "Select Inner Loop" },
    }
    for lhs, spec in pairs(select_maps) do
      vim.keymap.set({ "x", "o" }, lhs, function()
        ts_select.select_textobject(spec[1], "textobjects")
      end, { desc = spec[2] })
    end
  end

  local ok_move, ts_move = pcall(require, "nvim-treesitter-textobjects.move")
  if ok_move then
    local move_maps = {
      ["]f"] = { ts_move.goto_next_start, "@function.outer", "Next Function Start" },
      ["[f"] = { ts_move.goto_previous_start, "@function.outer", "Prev Function Start" },
      ["]F"] = { ts_move.goto_next_end, "@function.outer", "Next Function End" },
      ["[F"] = { ts_move.goto_previous_end, "@function.outer", "Prev Function End" },
      ["]m"] = { ts_move.goto_next_start, "@class.outer", "Next Class Start" },
      ["[m"] = { ts_move.goto_previous_start, "@class.outer", "Prev Class Start" },
      ["]M"] = { ts_move.goto_next_end, "@class.outer", "Next Class End" },
      ["[M"] = { ts_move.goto_previous_end, "@class.outer", "Prev Class End" },
      ["]a"] = { ts_move.goto_next_start, "@parameter.inner", "Next Argument Start" },
      ["[a"] = { ts_move.goto_previous_start, "@parameter.inner", "Prev Argument Start" },
    }
    for lhs, spec in pairs(move_maps) do
      vim.keymap.set({ "n", "x", "o" }, lhs, function()
        spec[1](spec[2], "textobjects")
      end, { desc = spec[3] })
    end
  end

  local ok_swap, ts_swap = pcall(require, "nvim-treesitter-textobjects.swap")
  if ok_swap then
    vim.keymap.set("n", "<leader>cp", function()
      ts_swap.swap_next("@parameter.inner")
    end, { desc = "Swap Next Parameter" })
    vim.keymap.set("n", "<leader>cP", function()
      ts_swap.swap_previous("@parameter.inner")
    end, { desc = "Swap Prev Parameter" })
  end
end
