-- 1. Set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 2. Load core options and keymaps
require("config.options")
require("config.keymaps")

-- 3. Automatic Bootstrap of Native Plugins (for new systems)
local pack_path = vim.fn.stdpath("data") .. "/site/pack/plugins/start"
local plugins = {
  { name = "gruvbox.nvim", repo = "https://github.com/ellisonleao/gruvbox.nvim.git" },
  { name = "plenary.nvim", repo = "https://github.com/nvim-lua/plenary.nvim.git" },
  { name = "nvim-web-devicons", repo = "https://github.com/nvim-tree/nvim-web-devicons.git" },
  { name = "nvim-autopairs", repo = "https://github.com/windwp/nvim-autopairs.git" },
  { name = "telescope.nvim", repo = "https://github.com/nvim-telescope/telescope.nvim.git" },
  { name = "telescope-fzf-native.nvim", repo = "https://github.com/nvim-telescope/telescope-fzf-native.nvim.git", build = "make" },
  { name = "grug-far.nvim", repo = "https://github.com/MagicDuck/grug-far.nvim.git" },
  { name = "toggleterm.nvim", repo = "https://github.com/akinsho/toggleterm.nvim.git" },
  { name = "nvim-treesitter", repo = "https://github.com/nvim-treesitter/nvim-treesitter.git", branch = "main" },
  { name = "nvim-treesitter-textobjects", repo = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects.git", branch = "main" },
  { name = "nvim-ts-context-commentstring", repo = "https://github.com/JoosepAlviste/nvim-ts-context-commentstring.git" },
  { name = "blink.lib", repo = "https://github.com/saghen/blink.lib.git" },
  {
    name = "blink.cmp",
    repo = "https://github.com/saghen/blink.cmp.git",
    build_fn = function()
      if vim.fn.executable("cargo") == 1 then
        local ok, cmp = pcall(require, "blink.cmp")
        if ok and type(cmp.build) == "function" then
          pcall(function()
            cmp.build():pwait()
          end)
        end
      end
    end,
  },
  { name = "friendly-snippets", repo = "https://github.com/rafamadriz/friendly-snippets.git" },
  { name = "nvim-lspconfig", repo = "https://github.com/neovim/nvim-lspconfig.git" },
  { name = "lazydev.nvim", repo = "https://github.com/folke/lazydev.nvim.git" },
  { name = "nvim-lint", repo = "https://github.com/mfussenegger/nvim-lint.git" },
  { name = "lualine.nvim", repo = "https://github.com/nvim-lualine/lualine.nvim.git" },
  { name = "gitsigns.nvim", repo = "https://github.com/lewis6991/gitsigns.nvim.git" },
  { name = "diffview.nvim", repo = "https://github.com/sindrets/diffview.nvim.git" },
  { name = "which-key.nvim", repo = "https://github.com/folke/which-key.nvim.git" },
  { name = "conform.nvim", repo = "https://github.com/stevearc/conform.nvim.git" },
  { name = "trouble.nvim", repo = "https://github.com/folke/trouble.nvim.git" },
  { name = "dressing.nvim", repo = "https://github.com/stevearc/dressing.nvim.git" },
  { name = "nvim-surround", repo = "https://github.com/kylechui/nvim-surround.git" },
  { name = "mason.nvim", repo = "https://github.com/williamboman/mason.nvim.git" },
  { name = "flash.nvim", repo = "https://github.com/folke/flash.nvim.git" },
  { name = "indent-blankline.nvim", repo = "https://github.com/lukas-reineke/indent-blankline.nvim.git" },
  { name = "fidget.nvim", repo = "https://github.com/j-hui/fidget.nvim.git" },
  { name = "nvim-tree.lua", repo = "https://github.com/nvim-tree/nvim-tree.lua.git" },
  { name = "bufferline.nvim", repo = "https://github.com/akinsho/bufferline.nvim.git" },
}

local function build_plugin_sync(plugin, plugin_path)
  if not plugin.build then
    return
  end
  local bin = plugin.build:match("^%S+")
  if not bin or vim.fn.executable(bin) ~= 1 then
    return
  end
  local out = vim.fn.system({ "sh", "-c", string.format("cd %q && %s", plugin_path, plugin.build) })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({ { "Build failed for " .. plugin.name .. ":\n" .. out, "WarningMsg" } }, true, {})
  end
end

local missing_plugins = {}
for _, plugin in ipairs(plugins) do
  local plugin_path = pack_path .. "/" .. plugin.name
  if vim.fn.empty(vim.fn.glob(plugin_path)) > 0 then
    table.insert(missing_plugins, plugin)
  end
end

if #missing_plugins > 0 then
  vim.api.nvim_echo({ { "Missing native plugins detected. Installing...", "WarningMsg" } }, true, {})
  vim.fn.mkdir(pack_path, "p")
  local pending_lua_builds = {}
  for _, plugin in ipairs(missing_plugins) do
    local plugin_path = pack_path .. "/" .. plugin.name
    vim.api.nvim_echo({ { "Cloning " .. plugin.name .. "...", "Normal" } }, true, {})
    local cmd = { "git", "clone", "--depth=1" }
    if plugin.branch then
      table.insert(cmd, "-b")
      table.insert(cmd, plugin.branch)
    end
    table.insert(cmd, plugin.repo)
    table.insert(cmd, plugin_path)
    local out = vim.fn.system(cmd)
    if vim.v.shell_error ~= 0 then
      vim.api.nvim_echo({ { "Failed to clone " .. plugin.name .. ":\n" .. out, "ErrorMsg" } }, true, {})
    else
      build_plugin_sync(plugin, plugin_path)
      if plugin.build_fn then
        table.insert(pending_lua_builds, plugin.build_fn)
      end
    end
  end
  vim.api.nvim_echo({ { "All plugins installed successfully! Please restart Neovim.", "WarningMsg" } }, true, {})
  -- Force Neovim to load the newly cloned packages immediately
  vim.cmd("packloadall")
  for _, fn in ipairs(pending_lua_builds) do
    fn()
  end
end

-- 4. Load native plugin configurations
require("plugins.ui")
require("plugins.editor")
require("plugins.coding")
require("plugins.treesitter")
require("plugins.lsp")

-- 5. Asynchronous Plugin Updater (:PluginUpdate)
-- Updates all installed native plugins in parallel without blocking the editor
vim.api.nvim_create_user_command("PluginUpdate", function()
  if #plugins == 0 then
    vim.api.nvim_echo({ { "No plugins found to update.", "WarningMsg" } }, true, {})
    return
  end

  local completed = 0
  local updated = {}
  local failed = {}

  for _, plugin in ipairs(plugins) do
    local name = plugin.name
    local path = pack_path .. "/" .. name
    if vim.fn.isdirectory(path) == 1 then
      local fetch_target = plugin.branch and ("origin " .. string.format("%q", plugin.branch)) or ""
      local cmd = string.format(
        "git -C %q fetch --depth=1 %s && git -C %q reset --hard FETCH_HEAD",
        path,
        fetch_target,
        path
      )
      if plugin.build then
        local bin = plugin.build:match("^%S+")
        if bin and vim.fn.executable(bin) == 1 then
          cmd = cmd .. string.format(" && (cd %q && %s)", path, plugin.build)
        end
      end
      vim.fn.jobstart({ "sh", "-c", cmd }, {
        on_exit = function(_, exit_code)
          completed = completed + 1
          if exit_code == 0 then
            table.insert(updated, name)
          else
            table.insert(failed, name)
          end

          -- Print summary once all jobs finish
          if completed == #plugins then
            vim.schedule(function()
              for _, p in ipairs(plugins) do
                if p.build_fn and vim.tbl_contains(updated, p.name) then
                  p.build_fn()
                end
              end
              local msg = { { "Plugin Update Complete!\n", "WarningMsg" } }
              if #updated > 0 then
                table.insert(msg, { "Successfully updated " .. #updated .. " plugins!\n", "Normal" })
              end
              if #failed > 0 then
                table.insert(msg, { "Failed to update: " .. table.concat(failed, ", ") .. "\n", "ErrorMsg" })
              end
              vim.api.nvim_echo(msg, true, {})
            end)
          end
        end,
      })
    else
      completed = completed + 1
    end
  end
end, {})

-- 6. Unused Native Plugin Cleaner (:PluginClean)
vim.api.nvim_create_user_command("PluginClean", function()
  if vim.fn.isdirectory(pack_path) ~= 1 then
    vim.api.nvim_echo({ { "Plugin directory does not exist.", "Normal" } }, true, {})
    return
  end

  local active = {}
  for _, plugin in ipairs(plugins) do
    active[plugin.name] = true
  end

  local unused = {}
  for _, entry in ipairs(vim.fn.readdir(pack_path)) do
    if not active[entry] then
      table.insert(unused, entry)
    end
  end

  if #unused == 0 then
    vim.api.nvim_echo({ { "No unused plugins found.", "Normal" } }, true, {})
    return
  end

  table.sort(unused)
  local choice = vim.fn.confirm(
    "Delete " .. #unused .. " unused plugin(s)?\n" .. table.concat(unused, ", "),
    "&Yes\n&No",
    2
  )
  if choice == 1 then
    for _, name in ipairs(unused) do
      vim.fn.delete(pack_path .. "/" .. name, "rf")
    end
    vim.api.nvim_echo({ { "Removed: " .. table.concat(unused, ", "), "WarningMsg" } }, true, {})
  end
end, {})

-- Automatic background update check (triggers once every 7 days)
local cache_dir = vim.fn.stdpath("cache")
local timestamp_file = cache_dir .. "/last_plugin_update"
local current_time = os.time()
local seven_days = 7 * 24 * 60 * 60

local last_update = 0
local f = io.open(timestamp_file, "r")
if f then
  local content = f:read("*all")
  f:close()
  last_update = tonumber(content) or 0
end

if current_time - last_update > seven_days then
  vim.defer_fn(function()
    vim.cmd("PluginUpdate")
    local f_write = io.open(timestamp_file, "w")
    if f_write then
      f_write:write(tostring(current_time))
      f_write:close()
    end
  end, 1000) -- Delays execution by 1 second to keep initial startup instantaneous
end
