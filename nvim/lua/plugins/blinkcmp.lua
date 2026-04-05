-- ╭────────────────────────────────────────────────────────────────╮
-- │                         blinkcmp Config                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/rafamadriz/friendly-snippets", name = "friendly-snippets" },
  { src = "https://github.com/saghen/blink.cmp", version = "v1.10.2", name = "blinkcmp" },
})

vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
  group = vim.api.nvim_create_augroup("SetupCompletion", { clear = true }),
  once = true,
  callback = function()
    require("blink.cmp").setup({

      keymap = {
        preset = "none",
        -- Enter：接受当前选项，否则回退默认行为
        ["<CR>"] = { "accept", "fallback" },
        ["<C-e>"] = { "show", "hide", "fallback" },

        -- Tab：选择下一个，或前进到片段占位符，否则回退
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        -- Shift+Tab：选择上一个，或回退到片段后退，否则回退
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      },

      -- 命令行补全设置
      cmdline = {
        enabled = true,
        keymap = {
          preset = "inherit",
          ["<CR>"] = { "accept_and_enter", "fallback" }
        },
        sources = { "cmdline", "path", "buffer" },
        completion = {
          menu = { auto_show = true, },
          ghost_text = { enabled = true },
          list = { selection = { preselect = false } },
        },
      },

      -- 外观设置
      appearance = {
        -- 使用与 nvim-cmp 相同的图标
        use_nvim_cmp_as_default = true,
        -- Nerd Font 变体
        nerd_font_variant = "mono",
      },

      -- 补全行为配置
      completion = {
        accept = {
          -- 自动补全括号（如函数后加括号）
          auto_brackets = { enabled = true },
        },
        documentation = {
          -- 自动显示文档窗口
          auto_show = true,
          -- 延迟 200ms 显示
          auto_show_delay_ms = 200,
        },
        keyword = {
          -- 补全触发关键字范围：全文
          range = "full"
        },
        list = {
          -- 不预选，但自动插入选中的项
          selection = { preselect = false, auto_insert = false }
        },
        -- 启用幽灵文本
        ghost_text = { enabled = true, },
      },

      -- 签名帮助（函数参数提示）配置
      signature = { enabled = false, },

      -- 补全源设置
      sources = {
        -- 默认启用的源
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = {
            name = "LSP",
            module = "blink.cmp.sources.lsp",
            score_offset = 2,
          },
          path = {
            name = "Path",
            module = "blink.cmp.sources.path",
            score_offset = 1,
          },
          snippets = {
            name = "Snippets",
            module = "blink.cmp.sources.snippets",
            score_offset = 4,
          },
          buffer = {
            name = "Buffer",
            module = "blink.cmp.sources.buffer",
            score_offset = 3,
          },
        },
      },
      -- 模糊匹配实现，优先使用 Rust 版本（更快），若无则警告并回退
      fuzzy = { implementation = "prefer_rust_with_warning" }
    })

    if vim.fn.has("nvim-0.11") == 1 and vim.lsp.config then
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })
    end
  end,
})
