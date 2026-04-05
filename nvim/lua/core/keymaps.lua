-- ╭────────────────────────────────────────────────────────────────╮
-- │                           nvim keymaps                         │
-- │                                              --- loner 2.12.26 │
-- ╰────────────────────────────────────────────────────────────────╯

local keymap = vim.keymap

-- 取消高亮
keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "取消高亮" })

-- Buffer
keymap.set("n", "<C-h>", "<cmd>bprevious<CR>", { silent = true, desc = "切换到上一个标签页" })
keymap.set("n", "<C-l>", "<cmd>bnext<CR>", { silent = true, desc = "切换到下一个标签页" })
-- keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { silent = true, desc = "关闭当前缓冲区" })
