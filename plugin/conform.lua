vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local Conform = require("conform")

local formatters_by_ft = {
  lua = { "stylua" },
  go = { "goimports", "gofumpt" },
  markdown = { "prettierd" },
  javascript = { "prettierd" },
  typescript = { "prettierd" },
  javascriptreact = { "prettierd" },
  typescriptreact = { "prettierd" },
  html = { "prettierd" },
  css = { "prettierd" },
  java = { "spotless" },
}

local ok, local_formatters = pcall(require, "config.local.conform")
if ok and local_formatters then
  formatters_by_ft = vim.tbl_extend("force", formatters_by_ft, local_formatters)
end

Conform.setup({
  notify_on_error = false,
  formatters_by_ft = formatters_by_ft,
  formatters = {
    spotless = {
      command = "mvn",
      args = { "-q", "spotless:apply" },
      cwd = function(_, ctx)
        return vim.fs.root(ctx.dirname, "pom.xml")
      end,
      stdin = false,
    },
  },
})

local map = require("config.utils").namespaced_keymap("conform")

map({ "n", "x" }, "<leader>f", function()
  Conform.format({ async = true, lsp_fallback = true })
end, "format buffer")
