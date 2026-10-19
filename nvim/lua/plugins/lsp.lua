-- ╭────────────────────────────────────────────────────────────────╮
-- │                       LSP Configuration                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/mason-org/mason.nvim", name = "mason" },
  { src = "https://github.com/neovim/nvim-lspconfig", name = "nvim-lspconfig"},
})


require("mason").setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "✗",
    },
  },
})

vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  float = true,
  signs = false,

      virtual_text = {
        prefix = "●",
        suffix = "",
        source = false,
        spacing = 4,
      },
    })

    -- keymap
    local map = function(key, func, desc, buf)
      local opts = { silent = true, desc = desc }
      if buf then
        opts.buffer = buf
      end
      vim.keymap.set("n", key, func, opts)
    end

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("MyLspAttach", { clear = true }),
      callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
          return
        end

        -- Inlay Hint
        if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
          map("<leader>th", function ()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = ev.buf })
          end, "LSP: 切换 Inlay Hints", ev.buf)
        end

        -- 应用按键映射
        map("<leader>h", vim.lsp.buf.signature_help, "LSP: 显示函数签名帮助", ev.buf)
        map("<leader>d", vim.diagnostic.open_float, "LSP: 在悬浮窗口显示诊断详情", ev.buf)
        map("<leader>ra", vim.lsp.buf.code_action, "LSP: 显示可用的代码操作", ev.buf)
        map("<leader>rn", vim.lsp.buf.rename, "LSP: 重命名符号", ev.buf)

        map("<leader>td", function()
          vim.diagnostic.config({ virtual_text = not vim.diagnostic.config().virtual_text })
        end, "LSP: 切换虚拟文本", ev.buf)

        map("<leader>gd", function() Snacks.picker.lsp_definitions() end, "LSP: 跳转到定义", ev.buf)
        map("<leader>gi", function() Snacks.picker.lsp_implementations() end, "LSP: 跳转到实现", ev.buf)
        map("<leader>go", function() Snacks.picker.lsp_type_definitions() end, "LSP: 跳转到类型定义", ev.buf)
        map("<leader>gr", function() Snacks.picker.lsp_references() end, "LSP: 查找引用", ev.buf)
        map("<leader>sd", function() Snacks.picker.diagnostics_buffer({ layout = "select" }) end, "LSP: 缓冲区诊断列表", ev.buf)
        map("<leader>sD", function() Snacks.picker.diagnostics() end, "LSP: 工作区诊断列表", ev.buf)
        map("<leader>ss", function() Snacks.picker.lsp_symbols() end, "LSP: 缓冲区文档符号", ev.buf)
        map("<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, "LSP: 工作区文档符号", ev.buf)
      end,
    })

    local servers = {
      -- Lua 语言服务器
      lua_ls = {},
      -- Python 语言服务器
      pyright = {},
      -- C/C++ 语言服务器
      clangd = {},
      -- QML 语言服务器
      qmlls = {
        root_markers = { ".qmlls.ini", ".git" },
      }
    }

    for server_name, server_opts in pairs(servers) do
      vim.lsp.config(server_name, server_opts)
      vim.lsp.enable(server_name)
    end
