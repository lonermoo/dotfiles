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
  -- highlight_overrides = {
  --   mocha = function(mocha)
  --     return {
  --       -- Snacks.Picker 的高亮显示
  --       SnacksPickerBorder = { fg = mocha.blue },
  --       SnacksTitle = { fg = mocha.maroon, bg = "NONE", style = { "bold", "italic" } },
  --       SnacksPickerInputTitle = { fg = mocha.maroon, bg = "NONE", style = { "bold", "italic" } },
  --       SnacksPickerPreviewTitle = { fg = mocha.yellow, bg = "NONE", style = { "bold", "italic" } },
  --       SnacksPickerInputBorder = { fg = mocha.yellow },
  --       SnacksWinSeparator = { fg = mocha.red }
  --     }
  --   end,
  -- },
  custom_highlights = function(colors)
    return {
      FloatBorder = { fg = colors.mauve },
      -- 光标高亮行数字高亮显示颜色
      CursorLineNr = { fg = colors.yellow, style = { "bold" } },
      -- nvim-surround 匹配符号的高亮显示
      NvimSurroundHighlight = { fg = colors.base, bg = colors.red, style = { "bold" } },
      -- whichkey 边框上文字的高亮显示
      WhichKeyTitle = { fg = colors.maroon, style = { "bold" } },
      -- Snacks.Picker 的高亮显示
      SnacksPickerBorder = { fg = colors.blue },
      SnacksTitle = { fg = colors.maroon, bg = "NONE", style = { "bold", "italic" } },
      SnacksPickerInputTitle = { fg = colors.maroon, bg = "NONE", style = { "bold", "italic" } },
      SnacksPickerPreviewTitle = { fg = colors.yellow, bg = "NONE", style = { "bold", "italic" } },
      SnacksPickerInputBorder = { fg = colors.yellow },
      SnacksWinSeparator = { fg = colors.red },
      -- Snacks.Indent 缩进线的颜色
      SnacksIndent = { fg = colors.surface2 },
      SnacksIndentScope = { fg = colors.mauve },
      SnacksIndent1 = { fg = colors.blue },
      SnacksIndent2 = { fg = colors.sapphire },
      SnacksIndent3 = { fg = colors.cyan },
      SnacksIndent4 = { fg = colors.teal },
      SnacksIndent5 = { fg = colors.green },
      SnacksIndent6 = { fg = colors.yellow },
      SnacksIndent7 = { fg = colors.peach },
      SnacksIndent8 = { fg = colors.red },
    }
  end,
})
vim.cmd("colorscheme catppuccin-nvim")
