-- ╭────────────────────────────────────────────────────────────────╮
-- │                         heirline Config                        │
-- │                                              --- loner 3.25.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/rebelot/heirline.nvim", name = "heirline" },
})

require("heirline").setup({
  statusline = require("plugins.heirline.statusline"),
  tabline = require("plugins.heirline.tabline"),
})
