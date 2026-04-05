-- ╭────────────────────────────────────────────────────────────────╮
-- │                            Yazi Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/mikavilpas/yazi.nvim", name = "yazi" },
  { src = "https://github.com/nvim-lua/plenary.nvim", name = "plenary" },
})

require("yazi").setup({
  open_for_directories = true,
  open_multiple_tabs = true,
  hooks = {
    yazi_closed_successfully = function()
      -- 检测是否从目录打开（只有一个空buffer时）
      local buffers = vim.api.nvim_list_bufs()
      local valid_bufs = vim.tbl_filter(function(b)
        return vim.api.nvim_buf_is_valid(b) and vim.fn.buflisted(b) == 1
      end, buffers)
      local wins = vim.api.nvim_list_wins()
      -- 如果只有一个非目录buffer且只有一个窗口，退出nvim
      if #valid_bufs <= 1 and #wins == 1 then
        local bufname = vim.api.nvim_buf_get_name(valid_bufs[1] or 0)
        if bufname == "" or vim.fn.isdirectory(bufname) == 1 then
          vim.cmd("qa!")
        end
      end
    end,
  },
})

vim.keymap.set({"n", "v"}, "<leader>e", "<cmd>Yazi<CR>", { silent = true, desc = "打开Yazi" })

-- 禁用netrw，默认使用yazi
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
