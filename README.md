# VaelShell (`vsh`) for Neovim

Full editor support for VaelShell (`.vsh`, `.vash`, `.vshm`) in Neovim: filetype detection, syntax highlighting, and LSP via `vsh lsp`.

## Contents

- `ftdetect/vaelshell.lua` — maps `*.vsh`/`*.vash`/`*.vshm` and the `#!/usr/bin/env vsh` shebang to the `vaelshell` filetype.
- `syntax/vaelshell.vim` — full Vim syntax file covering all VaelShell keywords, types, attributes, reserved globals, `$vars`, heredocs, strings/interpolations, comments, numbers/durations, operators, and flags.
- `ftplugin/vaelshell.lua` — sets `commentstring = "// %s"`, 2-space `shiftwidth`/`tabstop`, and starts `vsh lsp` with `vim.lsp.start`.

## Prerequisites

Build and install `vsh` so it is available on your `PATH`:

```sh
blood build vaelshell.cli.main -o ./vsh
install -m755 ./vsh ~/.local/bin/vsh
```

## Install with lazy.nvim

Add it to your `runtimepath` with this lazy.nvim spec:

```lua
{
  "vaelworks/vaelshell.nvim",
  ft = { "vaelshell" },
}
```

lazy.nvim puts the plugin on the `runtimepath`, so `ftdetect/`, `syntax/`, and `ftplugin/` are picked up automatically. The `ftplugin` starts `vsh lsp` (`vim.lsp.start({ name = "vaelshell-lsp", cmd = { "vsh", "lsp" }, ... })`) with `module.vshm`/`.git` as the project root.

## Install with packpath (manual / native packages)

```sh
mkdir -p ~/.local/share/nvim/site/pack/vaelshell/start
ln -s "$PWD/editors/neovim" ~/.local/share/nvim/site/pack/vaelshell/start/vaelshell
```

Or simply copy `ftdetect/`, `syntax/`, and `ftplugin/` into your config:

```sh
cp -r editors/neovim/ftdetect editors/neovim/syntax editors/neovim/ftplugin ~/.config/nvim/
```

Restart Neovim and open a `.vsh`/`.vash`/`.vshm` file (or a file with a `#!/usr/bin/env vsh` shebang) to verify highlighting and LSP.
