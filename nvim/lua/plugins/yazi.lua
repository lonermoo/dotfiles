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
    yazi_closed_successfully = function(chosen_file)
      if not chosen_file then
        local wins = vim.api.nvim_list_wins()
        local bufname = vim.fn.expand("%")
        if #wins == 1 and (bufname == "" or vim.fn.isdirectory(bufname) == 1) then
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
