# nvimrc

my neovim config

## on first install

when first installing all plugins, fff might return an error regarding a missing binary.

to fix this, run the following command once:

`:lua require("fff.download").download_or_build_binary()`

## lsp configs

in order to install all lsp servers, formatters and linters defined in the
[lsp configuration file](lua/config/lsp.lua) with mason, you can run:

`:MasonPathInstall`

if lsp servers need to be configured and enabled without being source controlled,
create a `lua/config/local/lsp.lua` file that returns the configs:

```lua
return {
  clangd = {
    cmd = { "clangd", "--offset-encoding=utf-16", "--function-arg-placeholders=0" },
  },
  gh_actions_ls = {},
}
```

formatters can also be locally defined in `lua/config/local/conform.lua`:

```lua
return {
  go = { "goimports", "gofumpt" },
  ocaml = { "ocamlformat" },
}
```

### zig

by default, zls is the lsp used for zig.

to use zigscient, set the env `ZIGSCIENT_LSP` to a non-empty string and
make sure `zigscient` is in your path.

## notable dependencies

- xclip/wl-clipboard (clipboard, check `:h clipboard`)
- gcc (nvim-treesitter)
- tree-sitter cli (nvim-treesitter)
- ripgrep (fzf)
- fd (fzf)
- zig (cs)
- rust (mason, fff)
- go (mason)
- npm (mason)
