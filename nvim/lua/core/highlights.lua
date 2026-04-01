-- ╭────────────────────────────────────────────────────────────────╮
-- │                        nvim highlights                         │
-- │                                              --- loner 2.12.26 │
-- ╰────────────────────────────────────────────────────────────────╯

-- vim.api.nvim_create_autocmd("ColorScheme", {
--   pattern = "*",  -- 匹配所有主题
--   callback = function()
--     vim.api.nvim_set_hl(0, "LineNr", { fg = "#c0c0c0" })
--     vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#33ffcc", bold = true })
--     vim.api.nvim_set_hl(0, "CursorLine", { bold = true, italic = true, bg = nil, fg = nil })
--     -- vim.api.nvim_set_hl(0, 'Search', { fg = '#f9e2b0', underline = true })
--     -- vim.api.nvim_set_hl(0, 'IncSearch', { fg = '#000000', bg = '#ffaa00', bold = true })
--     -- vim.api.nvim_set_hl(0, 'CurSearch', { fg = '#f9e2b0', bg = '#585b70', bold = true })
--     vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
--     vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none" })
--   end,
-- })
--
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = "lazy",
--   callback = function()
--     -- 让相关高亮组背景透明
--     vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--     vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
--   end,
-- })
--

-- 辅助函数：获取高亮组的前景色，若不存在则返回 nil
local function get_hl_fg(hl_name)
  local hl = vim.api.nvim_get_hl(0, { name = hl_name })
  return hl.fg
end

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    -- vim.api.nvim_set_hl(0, "LineNr", { fg = "#c0c0c0" })
    -- vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#33ffcc" })
    -- vim.api.nvim_set_hl(0, "CursorLine", { underline = true, bg = nil, fg = nil })

    -- Telescope 透明
    vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
    local border_fg = get_hl_fg("FloatBorder") or get_hl_fg("TelescopeBorder")
    if border_fg then
      vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = border_fg, bg = "none" })
    end
    -- 边框文字透明背景
    vim.api.nvim_set_hl(0, "TelescopeTitle", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopePromptTitle", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopePreviewTitle", { bg = "none" })
    vim.api.nvim_set_hl(0, "TelescopeResultsTitle", { bg = "none" })

    -- 浮动窗口透明（所有插件通用）
    local float_border_fg = get_hl_fg("FloatBorder")
    if float_border_fg then
      vim.api.nvim_set_hl(0, "FloatBorder", { fg = float_border_fg, bg = "none" })
    end
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

    -- -----------------------
    -- LSP Document Highlight 高亮
    -- -----------------------
    -- 光标停留时，高亮显示当前符号的所有引用位置
    -- 使用链接到 Visual 高亮组，自动适配主题
    vim.api.nvim_set_hl(0, "LspReferenceText", { link = "Visual", default = true })
    vim.api.nvim_set_hl(0, "LspReferenceRead", { link = "Visual", default = true })
    vim.api.nvim_set_hl(0, "LspReferenceWrite", { link = "Visual", default = true })

    -- 注释：内联提示和 Codelens 使用主题默认高亮
    -- LspInlayHint, LspInlayHintParameter, LspInlayHintType
    -- LspCodeLens, LspCodeLensSymbol
  end,
})
