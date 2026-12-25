vim.filetype.add({
  extension = { blood = "blood" },
})

vim.api.nvim_create_autocmd("User", {
  group = vim.api.nvim_create_augroup("nvim-treesitter_blood", { clear = true }),
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").blood = {
      install_info = {
        url = "https://github.com/anomalyco/tree-sitter-blood",
        revision = "53868306130cb4039580b2d12bf9d57684f93ab8",
        queries = "queries",
      },
      tier = 2,
    }
  end,
})
