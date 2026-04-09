-- ╭────────────────────────────────────────────────────────────────╮
-- │                        Sidekick Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/folke/sidekick.nvim", name = "sidekick" },
})

-- 初始化 sidekick
require("sidekick").setup({
  nes = {
    enabled = false,
  },

  -- AI CLI 集成配置
  cli = {
    watch = true,
    picker = "snacks",

    -- 终端窗口配置
    win = {
      layout = "right",
      split = {
        width = 0.7,
      },
    },

    -- 会话持久化配置
    mux = {
      backend = "tmux",
      enabled = true,
    }
  },

  -- Copilot 相关配置
  copilot = {
    status = {
      enabled = false,
    },
  },
})

-- ═══════════════════════════════════════════════════════════════
-- 快捷键配置
-- ═══════════════════════════════════════════════════════════════

vim.keymap.set({ "n", "t", "i", "x" }, "<C-.>", function()
  require("sidekick.cli").focus()
end, { desc = "聚焦 Sidekick 终端" })

vim.keymap.set("n", "<leader>aa", function()
  require("sidekick.cli").toggle()
end, { desc = "切换 AI CLI 终端" })

vim.keymap.set("n", "<leader>as", function()
  require("sidekick.cli").select()
end, { desc = "选择 AI 工具" })

vim.keymap.set("n", "<leader>ad", function()
  require("sidekick.cli").close()
end, { desc = "关闭当前 CLI 会话" })

vim.keymap.set("n", "<leader>af", function()
  require("sidekick.cli").send({ msg = "{file}" })
end, { desc = "发送当前文件到 AI" })

vim.keymap.set("x", "<leader>av", function()
  require("sidekick.cli").send({ msg = "{selection}" })
end, { desc = "发送选区到 AI" })

vim.keymap.set({ "n", "x" }, "<leader>ap", function()
  require("sidekick.cli").prompt()
end, { desc = "选择提示词" })
