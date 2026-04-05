-- ╭────────────────────────────────────────────────────────────────╮
-- │                          nvim autocmds                         │
-- │                                              --- loner 2.12.26 │
-- ╰────────────────────────────────────────────────────────────────╯

-- 复制时高亮复制内容
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    (vim.hl or vim.highlight).on_yank()
  end,
})

-- 文件缩进设置为2
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "qml" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- 禁用注释自动延续
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- 解决 Kitty 传给Nvim的内容中 ANSI 颜色码显示问题
vim.api.nvim_create_autocmd("FileType", {
  pattern = "kitty-scrollback",
  callback = function()
    -- 去除 ANSI 颜色码
    vim.cmd("%!sed -E 's/\\x1b\\[[0-9;]*[a-zA-Z]//g'")
    -- 设为只读
    vim.opt_local.readonly = true
    -- 可选：关闭很多无用的插件以提升性能
    vim.opt_local.buftype = "nofile"
  end
})
