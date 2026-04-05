-- ╭────────────────────────────────────────────────────────────────╮
-- │                          snacks Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/folke/snacks.nvim", name = "snacks" },
})

local Snacks = require("snacks")

Snacks.setup({
  image = { enable = true },
  picker = {
    matcher = { frecency = true, cwd_bonus = true, history_bonus = true },
    focus = "list",
  },
  notifier = { enable = true, timeout = 3000, },
  lazygit = {
    theme = {
      inactiveBorderColor = { fg = "SnacksIndent1" },
    }
  },
  terminal = {
    win = { style = "float", border = "rounded", },
  },
  indent = require("plugins.snacks.indent"),
  dashboard = require("plugins.snacks.dashboard"),
})

-- keymap
local map = function(key, func, desc)
	vim.keymap.set("n", key, func, { silent = true, desc = desc })
end

map("<leader>fo", function()
  Snacks.picker.smart({ layout = "sidebar" })
end, "Picker: 智能查找文件")

map("<leader>ff", function()
  Snacks.picker.recent({ layout = "sidebar"})
end, "Picker: 最近打开的文件")

map("<leader>fg", function()
  Snacks.picker.grep({ layout = "sidebar" })
end, "Picker: Grep全局搜索")

map("<leader>fn", Snacks.picker.notifications, "Picker: 查看通知历史")
map("<leader>fh", Snacks.picker.highlights, "Picker: 查看高亮")

map("<leader>bd", Snacks.bufdelete.delete, "删除当前 buffers")
map("<leader>bD", Snacks.bufdelete.other, "删除除当前外的所有 buffers")
map("<leader>bb", function()
  Snacks.picker.buffers({
    sort_lastused = true,
    layout = "select",
  })
end, "Picker: 当前缓冲区列表")

map("<leader>gg", function() Snacks.lazygit() end, "打开Lazygit")
