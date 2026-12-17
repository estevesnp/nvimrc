vim.pack.add({ "https://github.com/JetBrains/intellij-lsp.nvim" })

require("intellij-lsp").setup({
  inlay_hints = false,
  autotrigger = false,
  word_triggers = false,
  enter_accepts_completion = false,
  completeopt = false,
})
