-- ╭────────────────────────────────────────────────────────────────╮
-- │                        catppuccin Config                       │
-- │                                              --- loner 3.23.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" }
})

require("catppuccin").setup({
  flavour = "mocha",
  transparent_background = true,
  term_colors = true,
  float = { transparent = true, solid = true, },
  integrations = {
    mini = true,
    nvim_surround = true,
    noice = true,
    mason = true,
    which_key = true,
    snacks = true,
    blink_cmp = {
      style = "bordered",
    }
  },
  highlight_overrides = {
    mocha = function(mocha)
      return {
        CursorLineNr = { fg = mocha.yellow, style = { "bold" } },
        CursorLine = { fg = "none", bg = "none" },
        NvimSurroundHighlight = { fg = mocha.red, style = { "bold" } },
        WhichKeyTitle = { fg = mocha.maroon, style = { "bold" } },
     }
    end,
  },
})
vim.cmd("colorscheme catppuccin-nvim")
