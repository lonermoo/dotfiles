-- ╭────────────────────────────────────────────────────────────────╮
-- │                        Neovim Config                           │
-- │                                              --- loner 2.12.26 │
-- ╰────────────────────────────────────────────────────────────────╯

require("core.options")
require("core.autocmds")
require("core.keymaps")

require("plugins.utils")

require("plugins.catppuccin")
require("plugins.heirline.heirline")
require("plugins.snacks.snacks")

require("plugins.lsp")
require("plugins.treesitter")
require("plugins.blinkcmp")
require("plugins.noice")
