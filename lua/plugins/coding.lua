-- Configure Blazing-Fast Autocompletion (blink.cmp)
local ok_blink, blink = pcall(require, "blink.cmp")
if ok_blink then
  local has_lazydev = pcall(require, "lazydev.integrations.blink")
  local sources = {
    default = has_lazydev and { "lazydev", "lsp", "path", "snippets", "buffer" }
      or { "lsp", "path", "snippets", "buffer" },
  }
  if has_lazydev then
    sources.providers = {
      lazydev = {
        name = "LazyDev",
        module = "lazydev.integrations.blink",
        score_offset = 100,
      },
    }
  end

  blink.setup({
    keymap = {
      preset = "enter",
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
    },
    appearance = {
      use_nvim_cmp_as_default = true,
      nerd_font_variant = "mono",
    },
    fuzzy = {
      implementation = "lua",
    },
    signature = {
      enabled = true,
      window = {
        border = "rounded",
      },
    },
    cmdline = {
      enabled = true,
      keymap = { preset = "cmdline" },
      completion = {
        menu = { auto_show = true },
      },
    },
    completion = {
      ghost_text = { enabled = true },
      menu = {
        auto_show = true,
        border = "rounded",
        draw = {
          columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = {
          border = "rounded",
        },
      },
    },
    sources = sources,
  })
end

-- Configure Auto-Formatting (conform.nvim)
require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    javascript = { "prettierd", "prettier", stop_after_first = true },
    typescript = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    css = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    json = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
    python = { "black" },
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
    rust = { "rustfmt" },
    go = { "gofmt", "goimports" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
})

-- Format Command and Keymap
vim.api.nvim_create_user_command("Format", function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ["end"] = { args.line2, end_line:len() },
    }
  end
  require("conform").format({ async = true, lsp_fallback = true, range = range })
end, { range = true })

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format Code" })

-- Configure Asynchronous Linting (nvim-lint)
local ok_lint, lint = pcall(require, "lint")
if ok_lint then
  lint.linters_by_ft = {
    python = { "ruff" },
    javascript = { "eslint_d" },
    typescript = { "eslint_d" },
    javascriptreact = { "eslint_d" },
    typescriptreact = { "eslint_d" },
    sh = { "shellcheck" },
    bash = { "shellcheck" },
    lua = { "luacheck" },
    go = { "golangcilint" },
    markdown = { "markdownlint" },
  }

  local function run_available_linters()
    local names = lint.linters_by_ft[vim.bo.filetype] or {}
    local available = {}
    for _, name in ipairs(names) do
      local linter = lint.linters[name]
      if type(linter) == "function" then
        linter = linter()
      end
      local cmd = linter and (type(linter.cmd) == "function" and linter.cmd() or linter.cmd) or name
      if cmd and vim.fn.executable(cmd) == 1 then
        table.insert(available, name)
      end
    end
    if #available > 0 then
      lint.try_lint(available)
    end
  end

  vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
    group = vim.api.nvim_create_augroup("NvimLint", { clear = true }),
    callback = run_available_linters,
  })

  vim.keymap.set("n", "<leader>cL", run_available_linters, { desc = "Run Linter" })
end
