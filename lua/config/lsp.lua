local M = {}

local use_zigscient = (vim.env.ZIGSCIENT_LSP or "") ~= ""
local zigscient_exe = use_zigscient and vim.fn.exepath("zigscient") or ""

---lsp configs
---@type table<string, table>
M.configs = {
  zls = {
    settings = {
      enable_argument_placeholders = false,
    },
  },

  zigscient = {
    cmd = { zigscient_exe },
    filetypes = { "zig", "zir" },
    root_markers = { "build.zig", ".git" },
    settings = {
      enable_argument_placeholders = false,
    },
  },

  blood = {
    cmd = { "blood", "lsp" },
    filetypes = { "blood" },
    root_dir = function(bufnr, on_dir)
      local name = vim.api.nvim_buf_get_name(bufnr)
      local root = vim.fs.root(name, "workspace.blood")
        or vim.fs.root(name, "package.blood")
        or vim.fs.root(name, ".git")
      if root then
        on_dir(root)
      end
    end,
  },

  gopls = {
    settings = {
      gopls = {
        analyses = {
          fieldalignment = false,
          useany = true,
        },
        semanticTokens = true,
        staticcheck = true,
        directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
      },
    },
  },

  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        cargo = {
          buildScripts = {
            enable = true,
          },
        },
        procMacro = {
          enable = true,
        },
        check = {
          command = "clippy",
        },
        completion = {
          callable = {
            snippets = "add_parentheses",
          },
        },
      },
    },
  },

  clangd = {
    cmd = { "clangd", "--offset-encoding=utf-16", "--function-arg-placeholders=0" },
  },

  bashls = {
    filetypes = { "sh", "bash", "zsh", "zshrc" },
  },

  ---------------------
  -- lspconfig defaults

  -- lua
  lua_ls = {},
  stylua = {},
  -- odin
  ols = {},
  -- typescript/javascript
  ts_ls = {},
  -- python
  pyright = {},
  ruff = {},
  -- shell
  fish_lsp = {},
  -- data
  jsonls = {},
  tombi = {},
  yamlls = {},
  -- web
  html = {},
  emmet_language_server = {},
  cssls = {},
}

if use_zigscient and zigscient_exe ~= "" then
  M.configs.zls = nil
else
  M.configs.zigscient = nil
end

local ok, local_configs = pcall(require, "config.local.lsp")
if ok and local_configs then
  M.configs = vim.tbl_extend("force", M.configs, local_configs)
end

---formatters, debuggers and linters to have in path, possibly with mason
---@type string[]
M.formatters_and_tools = {
  -- go formatting
  "goimports",
  "gofumpt",
  "golangci-lint",
  -- ts/js, md, html, css formatting
  "prettierd",
  -- zig debugging
  "codelldb",
}

return M
