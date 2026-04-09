-- ╭────────────────────────────────────────────────────────────────╮
-- │                           Utils Config                         │
-- │                                              --- loner 3.25.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/keaising/im-select.nvim", name = "im-select" },
  { src = "https://github.com/kylechui/nvim-surround", name = "nvim-surround" },
  { src = "https://github.com/windwp/nvim-autopairs", name = "nvim-autopairs" },
  { src = "https://github.com/folke/which-key.nvim", name = "which-key" },
  { src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons", name = "nvim-web-devicons"}
})

-- 自动切换输入法
require("im_select").setup({
  set_default_events = { "VimEnter", "FocusGained", "InsertLeave", "CmdlineLeave", "WinEnter" },
  -- set_previous_events = { "InsertEnter" },
  set_previous_events = {},

})
-- 环绕符号
require("nvim-surround").setup()
-- 图标库
require("nvim-web-devicons").setup()
-- gitsigns
require("gitsigns").setup()
-- require("gitsigns").setup({
--   signs = {
--     add = { text = "│" },
--     change = { text = "│" },
--     delete = { text = "│" },
--   },
--   signcolumn = true,
--   numhl = false,
-- })

-- 键位映射
local wk = require("which-key")
wk.setup({
  preset = "helix",
})

wk.add({
  { "<leader>?", function() wk.show({ global = false }) end, desc = "查看绑定的快捷键" },
})

vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
  group = vim.api.nvim_create_augroup("SetupMyUtils", { clear = true }),
  once = true,
  callback = function()
    -- 自动匹配括号
    require("nvim-autopairs").setup({
      enable_check_bracket_line = false,
    })
  end,
})
