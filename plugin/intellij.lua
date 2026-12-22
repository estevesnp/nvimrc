vim.pack.add({ "https://github.com/JetBrains/intellij-lsp.nvim" })

require("intellij-lsp").setup({
  inlay_hints = false,
  completion = false,
})
