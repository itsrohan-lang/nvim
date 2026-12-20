-- Configure lazydev.nvim for Neovim Lua API intelligence
local ok_lazydev, lazydev = pcall(require, "lazydev")
if ok_lazydev then
  lazydev.setup({
    library = {
      { path = "${3rd}/luv/library", words = { "vim%.uv" } },
    },
  })
end

-- Configure diagnostics display
vim.diagnostic.config({
  severity_sort = true,
  underline = true,
  update_in_insert = false,
  virtual_text = {
    spacing = 4,
    prefix = "●",
  },
  float = {
    border = "rounded",
    source = "if_many",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = "󰌵 ",
    },
  },
})

-- Set up keymaps and buffer capabilities when an LSP attaches (native Neovim 0.11+ API)
-- Leaves Neovim built-in gr* (grn, gra, grr, gri, grt, grx) and [d/]d intact.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "Go to Definition")
    map("n", "gD", vim.lsp.buf.declaration, "Go to Declaration")
    map("n", "K", function()
      vim.lsp.buf.hover({ border = "rounded" })
    end, "Hover Documentation")
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename Symbol")
    map("n", "<leader>cd", function()
      vim.diagnostic.open_float({ border = "rounded" })
    end, "Line Diagnostics")

    if client and client:supports_method("textDocument/inlayHint") then
      map("n", "<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
      end, "Toggle Inlay Hints")
    end

    if client and client:supports_method("textDocument/documentHighlight") then
      local hl_group = vim.api.nvim_create_augroup("LspDocHighlight_" .. bufnr, { clear = true })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        group = hl_group,
        buffer = bufnr,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = hl_group,
        buffer = bufnr,
        callback = vim.lsp.buf.clear_references,
      })
      vim.api.nvim_create_autocmd("LspDetach", {
        group = hl_group,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.clear_references()
          pcall(vim.api.nvim_del_augroup_by_id, hl_group)
        end,
      })
    end
  end,
})

local ok_blink, blink = pcall(require, "blink.cmp")
local capabilities = ok_blink and blink.get_lsp_capabilities() or vim.lsp.protocol.make_client_capabilities()

local servers = {
  "lua_ls",
  "nil_ls",
  "nixd",
  "ts_ls",
  "html",
  "cssls",
  "pyright",
  "jsonls",
  "yamlls",
  "clangd",
  "gopls",
  "rust_analyzer",
  "zls",
  "intelephense",
  "sqlls",
  "sqls",
}

-- Mapping of server names to their CLI command names
local server_executables = {
  lua_ls = "lua-language-server",
  nil_ls = "nil",
  nixd = "nixd",
  ts_ls = "typescript-language-server",
  html = "vscode-html-language-server",
  cssls = "vscode-css-language-server",
  pyright = "pyright-langserver",
  jsonls = "vscode-json-language-server",
  yamlls = "yaml-language-server",
  clangd = "clangd",
  gopls = "gopls",
  rust_analyzer = "rust-analyzer",
  zls = "zls",
  intelephense = "intelephense",
  sqlls = "sql-language-server",
  sqls = "sqls",
}

local server_settings = {
  lua_ls = {
    Lua = {
      runtime = { version = "LuaJIT" },
      telemetry = { enable = false },
    },
  },
  nixd = {
    nixd = {
      formatting = {
        command = { "alejandra" },
      },
      nixpkgs = {
        expr = "import <nixpkgs> { }",
      },
    },
  },
  rust_analyzer = {
    ["rust-analyzer"] = {
      cargo = { allFeatures = true },
    },
  },
}

-- Detect NixOS
local is_nixos = false
local f = io.open("/etc/os-release", "r")
if f then
  local content = f:read("*a")
  if content:match("ID=nixos") or content:match('ID="nixos"') then
    is_nixos = true
  end
  f:close()
end

-- Only run Mason if we are NOT on NixOS (Pure Nix installs LSPs globally)
if not is_nixos then
  require("mason").setup({
    ui = {
      border = "rounded",
      icons = {
        package_installed = "✓",
        package_pending = "➜",
        package_uninstalled = "✗",
      },
    },
  })
end

-- Configure and enable each server using native Neovim 0.11+ APIs
-- Only enable servers whose CLI command is actually installed to prevent spawn errors
for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    capabilities = capabilities,
    settings = server_settings[server],
  })
  local exec = server_executables[server]
  if not exec or vim.fn.executable(exec) == 1 then
    vim.lsp.enable(server)
  end
end
