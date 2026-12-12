-- block cursor
vim.o.guicursor = ""
vim.o.cursorline = true

-- relative line number
vim.o.number = true
vim.o.relativenumber = true

-- tab / indentation opts
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.smarttab = true
vim.o.smartindent = true

local two_space_tab_filetypes = {
  "css",
  "html",
  "javascript",
  "javascriptreact",
  "json",
  "jsonc",
  "lua",
  "markdown",
  "nix",
  "ocaml",
  "typescript",
  "typescriptreact",
  "zsh",
}

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("two-space-indent", { clear = true }),
  pattern = two_space_tab_filetypes,
  callback = function(event)
    local opts = vim.bo[event.buf]
    opts.tabstop = 2
    opts.softtabstop = 2
    opts.shiftwidth = 2
  end,
})

-- search opts
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.inccommand = "split"

-- ask before erroring (e.g. closing unsaved file)
vim.o.confirm = true

-- always show gutter
vim.o.signcolumn = "yes"

-- disable wrap text
vim.o.wrap = false

-- line at col 80
vim.o.colorcolumn = "80"

-- top and bottom scrollof
vim.o.scrolloff = 5

-- key combination timeout
vim.o.updatetime = 50
vim.o.timeoutlen = 300

-- border around floating windows (e.g. K)
vim.o.winborder = "single"

-- folds
vim.o.foldlevel = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- netrw relative line number
vim.g.netrw_bufsettings = "noma nomod nu rnu nobl nowrap ro"
vim.g.netrw_banner = 0

-- undofile
vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true

-- yank operations
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("post-yank-ops", { clear = true }),
  callback = function()
    -- highlight on yank
    vim.hl.hl_op()

    -- yank ring
    if vim.v.event.operator == "y" then
      for i = 9, 1, -1 do -- Shift all numbered registers.
        vim.fn.setreg(tostring(i), vim.fn.getreg(tostring(i - 1)))
      end
    end
  end,
})

-- setup diagnostics
require("config.diagnostics").set_default_diagnostic()
