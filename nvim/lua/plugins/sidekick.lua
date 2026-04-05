-- ╭────────────────────────────────────────────────────────────────╮
-- │                        Sidekick Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

-- 添加插件到包路径
vim.pack.add({
  { src = "https://github.com/folke/sidekick.nvim", name = "sidekick" },
})

-- 初始化 sidekick
require("sidekick").setup({
  nes = {
    enabled = false,
    -- debounce = 100,        -- 触发延迟（毫秒）
    -- diff = {
    --   inline = "words",    -- 内联 diff 模式: "words" | "chars" | false
    --   show = "always",     -- 显示模式: "always" | "cursor"
    -- },
    -- signs = true,          -- 显示标记
    -- jumplist = true,       -- 添加入跳转列表
  },

  -- AI CLI 集成配置
  cli = {
    watch = true,             -- 自动重载 AI 修改的文件
    picker = "snacks",        -- 选择器后端: "snacks" | "telescope" | "fzf-lua"

    -- 终端窗口配置
    win = {
      layout = "right",
      split = {
        width = 0.4,
        height = 0.4,
      },
    },

    -- 会话持久化配置
    mux = {
      enabled = false,        -- 是否启用持久化（需要 tmux 或 zellij）
      -- backend = "tmux",    --  multiplexer 后端: "tmux" | "zellij"
      -- create = "terminal", -- 创建方式: "terminal" | "window" | "split"
    },

    -- AI 工具配置（预置了多种工具的配置）
    -- tools = {
    --   opencode = {},       -- OpenCode
    --   claude = {},         -- Claude Code
    --   gemini = {},         -- Google Gemini CLI
    --   aider = {},          -- Aider
    --   copilot = {},        -- GitHub Copilot CLI
    --   codex = {},          -- OpenAI Codex
    --   cursor = {},         -- Cursor CLI
    -- },

    -- 预置提示词（可自定义）
    -- prompts = {
    --   explain = "Explain {this}",         -- 解释代码
    --   fix = "Can you fix {this}?",        -- 修复代码
    --   optimize = "How can {this} be optimized?",  -- 优化代码
    --   review = "Can you review {file} for any issues or improvements?",  -- 审查代码
    --   tests = "Can you write tests for {this}?",  -- 写测试
    --   document = "Add documentation to {function|line}",  -- 添加文档
    -- },
  },

  -- Copilot 相关配置
  copilot = {
    -- status = {
    --   enabled = true,      -- 启用状态显示
    --   level = vim.log.levels.WARN,  -- 通知级别
    -- },
  },

  -- UI 配置
  ui = {
    -- icons = {
    --   nes = " ",
    --   attached = " ",
    --   started = " ",
    -- },
  },

  -- debug = false,          -- 调试模式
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

vim.keymap.set({ "n", "x" }, "<leader>at", function()
  require("sidekick.cli").send({ msg = "{this}" })
end, { desc = "发送当前内容到 AI" })

vim.keymap.set("n", "<leader>af", function()
  require("sidekick.cli").send({ msg = "{file}" })
end, { desc = "发送当前文件到 AI" })

vim.keymap.set("x", "<leader>av", function()
  require("sidekick.cli").send({ msg = "{selection}" })
end, { desc = "发送选区到 AI" })

vim.keymap.set({ "n", "x" }, "<leader>ap", function()
  require("sidekick.cli").prompt()
end, { desc = "选择提示词" })

-- ═══════════════════════════════════════════════════════════════
-- NES (Next Edit Suggestions) 快捷键配置
-- 注意：需要 Copilot LSP 和 Copilot 订阅才能使用
-- ═══════════════════════════════════════════════════════════════

-- 按 Tab 跳转或应用下一个编辑建议
-- 如果没有建议则回退到普通 Tab
vim.keymap.set({ "n", "i" }, "<Tab>", function()
  if not require("sidekick").nes_jump_or_apply() then
    return "<Tab>"
  end
end, { expr = true, desc = "跳转或应用 NES 建议" })

-- NES 相关命令（可命令行使用）
-- :Sidekick nes apply    -- 应用当前编辑
-- :Sidekick nes clear    -- 清除当前编辑
-- :Sidekick nes toggle   -- 切换 NES 开关
-- :Sidekick nes update   -- 手动触发建议

-- ═══════════════════════════════════════════════════════════════
-- 其他常用命令
-- ═══════════════════════════════════════════════════════════════

-- :Sidekick cli show name=opencode   -- 直接打开指定 AI
-- :Sidekick cli prompt               -- 选择提示词
-- :checkhealth sidekick              -- 检查配置状态
