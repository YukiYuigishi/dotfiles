# Neovim

Use Neovim 0.12+ and a C compiler. Install tree-sitter-cli 0.26.1+ before
installing parsers. On macOS, run `brew install tree-sitter-cli`.

After lazy.nvim finishes installing plugins, run the following in Neovim
to install the additional parsers used on this machine.

```vim
:TSInstall c cpp go rust typescript tsx javascript toml yaml json html css make elixir
```

Run `:TSUpdate` after updating nvim-treesitter. Reopen the buffer to enable
highlighting after installing a new parser. Indentation and folding retain
their normal filetype settings.
