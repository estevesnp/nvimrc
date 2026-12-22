vim.pack.add({ "https://github.com/JetBrains/intellij-lsp.nvim" })

require("intellij-lsp").setup({
  completion = false,

  references = false,
  inlay_hints = false,
  document_highlight = false,
  signature_help = false,
  keymaps = false,
  format_on_save = false,
})
