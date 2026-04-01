-- ╭────────────────────────────────────────────────────────────────╮
-- │                          snacks Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/folke/snacks.nvim", name = "snacks" },
})

require("snacks").setup({
  picker = {
    matcher = { frecency = true, cwd_bonus = true, history_bonus = true },
    formatters = { icon_width = 3 },
  },
  notifier = { timeout = 3000, },
  lazygit = { configure = true, },
  terminal = {
    win = { style = "float", border = "rounded", },
  },
  indent = require("plugins.snacks.indent"),
  dashboard = require("plugins.snacks.dashboard"),
})

vim.keymap.set("n", "<leader>fo", function() Snacks.picker.smart() end, { desc = "picker: 智能查找文件" })
vim.keymap.set("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Picker: 查找文件" })
vim.keymap.set("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Picker: Grep全局搜索" })
vim.keymap.set("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Picker: 当前缓冲区列表" })
vim.keymap.set("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Picker: 最近打开的文件" })
