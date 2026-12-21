# NOTT for Neovim

Nótt, Rökkr and Dagr, the dark, graphite and light variants of [NOTT theme](https://github.com/nott-theme/nott), for Neovim.

<!-- screenshots -->
<p><img src="images/nott.png" alt="NOTT Nótt in Neovim"></p>

<p><img src="images/rokkr.png" alt="NOTT Rökkr in Neovim"></p>

<p><img src="images/dagr.png" alt="NOTT Dagr in Neovim"></p>
<!-- /screenshots -->

## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "nott-theme/neovim",
  name = "nott.nvim",
  priority = 1000,
  opts = {
    transparent = false,
    italic_comments = true,
  },
  config = function(_, opts)
    require("nott").setup(opts)
    vim.cmd.colorscheme("nott")
  end,
}
```

Four colour schemes are included:

- `nott` follows `vim.o.background` (dark loads NOTT Nótt, light loads NOTT Dagr).
- `nott-night` always loads NOTT Nótt.
- `nott-twilight` always loads NOTT Rökkr.
- `nott-day` always loads NOTT Dagr.

Options passed to `require("nott").setup(opts)`:

- `transparent` (`boolean`, default `false`): leave the editor background unset.
- `italic_comments` (`boolean`, default `true`): render comments in italic.

For [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim):

```lua
require("lualine").setup({
  options = {
    theme = "nott",
  },
})
```

## Manual install

1. Clone this repository into your Neovim package path:

   ```sh
   git clone https://github.com/nott-theme/neovim.git ~/.local/share/nvim/site/pack/nott/start/nott.nvim
   ```

2. Add this to `~/.config/nvim/init.lua`:

   ```lua
   require("nott").setup({
     transparent = false,
     italic_comments = true,
   })
   vim.cmd.colorscheme("nott")
   ```

## Contributing

Issues and pull requests are welcome. The colours come from the palette in [nott-theme/nott](https://github.com/nott-theme/nott), so a colour change starts there.

## License

[MIT](./LICENSE)
