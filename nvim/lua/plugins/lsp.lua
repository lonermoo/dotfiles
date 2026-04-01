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

  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN]  = " ",
      [vim.diagnostic.severity.INFO]  = " ",
      [vim.diagnostic.severity.HINT]  = " ",
    },
  },

  virtual_text = {
    prefix = "●",
    suffix = "",
    source = false,
    spacing = 4,
  },
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("MyLspAttach", { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
      return
    end

    -- Inlay Hint
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
      vim.keymap.set("n", "<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = ev.buf })
      end, { buffer = ev.buf, desc = "LSP: 切换 Inlay Hints" })
    end

    -- 应用按键映射
    local function with_desc(desc)
      return { buffer = ev.buf, silent = true, desc = desc }
    end
    vim.keymap.set("n", "<leader>sh", vim.lsp.buf.signature_help, with_desc("LSP: 显示函数签名帮助"))
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, with_desc("LSP: 显示可用的代码操作"))
    vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, with_desc("LSP: 重命名符号"))
    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, with_desc("LSP: 在悬浮窗口显示诊断详情"))
    vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, with_desc("LSP: 将诊断信息添加到位置列表"))
    vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, with_desc("LSP: 跳转到定义"))
    vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, with_desc("LSP: 跳转到实现"))
    vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, with_desc("LSP: 查找引用"))
    vim.keymap.set("n", "<leader>go", vim.lsp.buf.type_definition, with_desc("LSP: 跳转到类型定义"))
  end,
})

local servers = {
  -- Lua 语言服务器
  lua_ls = {},
  -- Python 语言服务器
  pyright = {},
  -- C/C++ 语言服务器
  clangd = {},
}

for server_name, server_opts in pairs(servers) do
  vim.lsp.config(server_name, server_opts)
  vim.lsp.enable(server_name)
end
