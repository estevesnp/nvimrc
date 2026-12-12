local M = {}

---lsp configs
---@type table<string, table>
M.configs = {
  zls = {
    settings = {
      enable_argument_placeholders = false,
    },
  },

  zigscient = {
    cmd = { vim.fn.exepath("zigscient") },
    filetypes = { "zig", "zir" },
    root_markers = { "build.zig", ".git" },
    settings = {
      enable_argument_placeholders = false,
    },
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
  -- ocaml
  ocamllsp = {},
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

---@return boolean
local function check_use_zigscient()
  local env = vim.env.ZIGSCIENT_LSP or ""
  local zigscient_exe = M.configs.zigscient.cmd[1]
  return env ~= "" and zigscient_exe ~= ""
end

if check_use_zigscient() then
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
