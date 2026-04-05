-- ╭────────────────────────────────────────────────────────────────╮
-- │                       Heirline.Statusline                      │
-- │                                              --- loner 3.25.26 │
-- ╰────────────────────────────────────────────────────────────────╯

local palette = require("catppuccin.palettes").get_palette("mocha")
local conditions = require("heirline.conditions")
local mini_icons = require("mini.icons")
local utils = require("heirline.utils")
local colors = {
  diag_warn = utils.get_highlight("DiagnosticWarn").fg,
  diag_error = utils.get_highlight("DiagnosticError").fg,
  diag_hint = utils.get_highlight("DiagnosticHint").fg,
  diag_info = utils.get_highlight("DiagnosticInfo").fg,
}

-- Sidekick 模块预加载：避免每次 redraw 都执行 require
local sidekick_status_ok, sidekick_status = pcall(require, "sidekick.status")

-- Diagnostics 缓存：避免每次 redraw 都调用 vim.diagnostic.get()
-- 缓存结构: { [buffer_number] = { errors = n, warnings = n, hints = n, info = n } }
local diagnostics_cache = {}

-- 更新指定 buffer 的诊断缓存
local function update_diagnostics_cache(bufnr)
  diagnostics_cache[bufnr] = {
    errors = #vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.ERROR }),
    warnings = #vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.WARN }),
    hints = #vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.HINT }),
    info = #vim.diagnostic.get(bufnr, { severity = vim.diagnostic.severity.INFO }),
  }
end

-- 监听诊断变化事件：当诊断结果改变时触发
vim.api.nvim_create_autocmd("DiagnosticChanged", {
  callback = function(args)
    update_diagnostics_cache(args.buf)
  end
})

-- 兜底事件：buffer 重新加载时刷新缓存
vim.api.nvim_create_autocmd("BufReadPost", {
  callback = function(args)
    update_diagnostics_cache(args.buf)
  end
})

-- LSP 客户端缓存：避免每次 redraw 都调用 vim.lsp.get_clients()
-- 缓存结构: { [buffer_number] = { names = { "ts_ls", "eslint" } } }
local lsp_cache = {}

-- 更新指定 buffer 的 LSP 客户端缓存
local function update_lsp_cache(bufnr)
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  local names = vim.tbl_map(function(c) return c.name end, clients)
  lsp_cache[bufnr] = { names = names }
end

-- 监听 LSP Attach：当 LSP 客户端绑定到 buffer 时触发
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    update_lsp_cache(args.buf)
  end
})

-- 监听 LSP Detach：当 LSP 客户端解绑时触发
vim.api.nvim_create_autocmd("LspDetach", {
  callback = function(args)
    update_lsp_cache(args.buf)
  end
})

local Mode = {
  static = {
    mode_names = {
      n = "Normal",
      no = "Operator",
      nov = "Operator",
      noV = "Operator",
      ["no\22"] = "Operator",
      niI = "Normal",
      niR = "Normal",
      niV = "Normal",
      nt = "Normal",
      v = "Visual",
      vs = "Visual",
      V = "Visual",
      Vs = "Visual",
      ["\22"] = "Visual",
      ["\22s"] = "Visual",
      s = "Select",
      S = "Select",
      ["\19"] = "Select",
      i = "Insert",
      ic = "Insert",
      ix = "Insert",
      R = "Replace",
      Rc = "Replace",
      Rx = "Replace",
      Rv = "Virtual",
      Rvc = "Virtual",
      Rvx = "Virtual",
      c = "Command",
      cv = "Ex",
      r = "Hit-Enter",
      rm = "More",
      ["r?"] = "Confirm",
      ["!"] = "Shell",
      t = "Terminal",
    },
    mode_colors = {
      n = palette.base,
      nt = palette.base,
      i = palette.yellow,
      v = palette.mauve,
      V = palette.mauve,
      ["\22"] = palette.mauve,
      c = palette.red,
      s = palette.pink,
      S = palette.pink,
      ["\19"] = palette.pink,
      R = palette.peach,
      r = palette.peach,
      ["!"] = palette.red,
      t = palette.blue,
    }
  },
  init = function(self)
    self.mode = vim.fn.mode(1)
  end,
  provider = function(self)
    return "  " .. self.mode_names[self.mode] .. " "
  end,
  hl = function(self)
    local mode = self.mode:sub(1, 1)
    return { fg = self.mode_colors[mode], bold = true }
  end,
}

local FileIcon = {
  init = function(self)
    local filename = self.filename
    self.icon, self.icon_color = mini_icons.get("file", filename)
  end,
  provider = function(self)
    return self.icon and (" " .. self.icon .. " ")
  end,
  hl = function(self)
    return { fg = utils.get_highlight(self.icon_color).fg }
  end
}

local FileName = {
  provider = function(self)
    local name = vim.fn.fnamemodify(self.filename, ":t")
    return name == "" and "[No Name] " or name .. " "
  end,
  hl = { fg = palette.blue, bold = true },
}

local FileFlags = {
  {
    condition = function()
      return vim.bo.modified
    end,
    provider = " ",
    hl = { fg = palette.yellow },
  },
  {
    condition = function()
      return not vim.bo.modifiable or vim.bo.readonly
    end,
    provider = " ",
    hl = { fg = palette.base },
  },
}

local FileNameBlock = {
  init = function(self)
    self.filename = vim.api.nvim_buf_get_name(0)
  end,
}

local Diagnostics = {
  condition = conditions.has_diagnostics,
  static = {
    error_icon = " ",
    warn_icon = " ",
    info_icon = " ",
    hint_icon = " ",
  },

  init = function(self)
    -- 从缓存读取诊断数据，而非每次 redraw 都调用 vim.diagnostic.get()
    local bufnr = vim.api.nvim_get_current_buf()
    local cache = diagnostics_cache[bufnr]
    if cache then
      self.errors = cache.errors
      self.warnings = cache.warnings
      self.hints = cache.hints
      self.info = cache.info
    else
      -- 兜底：首次加载时没有缓存，直接计算
      update_diagnostics_cache(bufnr)
      cache = diagnostics_cache[bufnr]
      self.errors = cache.errors
      self.warnings = cache.warnings
      self.hints = cache.hints
      self.info = cache.info
    end
  end,

  {
    provider = function(self)
      return self.errors > 0 and (self.error_icon .. self.errors .. " ")
    end,
    hl = { fg = colors.diag_error, bg = nil },
  },
  {
    provider = function(self)
      return self.warnings > 0 and (self.warn_icon .. self.warnings .. " ")
    end,
    hl = { fg = colors.diag_warn, bg = nil },
  },
  {
    provider = function(self)
      return self.info > 0 and (self.info_icon .. self.info .. " ")
    end,
    hl = { fg = colors.diag_info, bg = nil },
  },
  {
    provider = function(self)
      return self.hints > 0 and (self.hint_icon .. self.hints)
    end,
    hl = { fg = colors.diag_hint, bg = nil },
  },
}

local Git = {
  condition = conditions.is_git_repo,
  init = function(self)
    self.status_dict = vim.b.gitsigns_status_dict
  end,
  { provider = "", hl = { fg = palette.surface2 } },
  {
    provider = function(self)
      return "  " .. self.status_dict.head .. " "
    end,
    hl = { fg = palette.yellow, bg = palette.surface2, bold = true },
  },
  { provider = "", hl = { fg = palette.surface2 } },
}

local LSPActive = {
  condition = conditions.lsp_attached,
  init = function(self)
    -- 从缓存读取 LSP 客户端列表，而非每次 redraw 都调用 vim.lsp.get_clients()
    local bufnr = vim.api.nvim_get_current_buf()
    local cache = lsp_cache[bufnr]
    if cache then
      self.clients = cache.names
    else
      -- 兜底：首次加载时没有缓存，直接计算
      update_lsp_cache(bufnr)
      self.clients = lsp_cache[bufnr].names
    end
  end,
  provider = function(self)
    if #self.clients == 0 then return "" end
    return "  " .. table.concat(self.clients, ", ") .. " "
  end,
  hl = { fg = palette.mauve, bold = true },
}

local SidekickCLI = {
  condition = function()
    return sidekick_status_ok
  end,
  init = function(self)
    local cli_status = sidekick_status.cli()
    self.has_cli = cli_status and #cli_status > 0
  end,
  provider = function(self)
    return self.has_cli and "  " or "  "
  end,
  hl = function(self)
    return self.has_cli
      and { fg = palette.green, bold = true }
      or { fg = palette.pink, bold = true }
  end,
}

local Ruler = {
  provider = " %L/%l:%c ",
  hl = { fg = palette.pink, bold = true },
}

vim.opt.laststatus = 3

return {
  utils.surround({ "", ""}, function() return palette.surface2 end, Mode),
  utils.insert(FileNameBlock, FileIcon, FileName, FileFlags),
  { provider = "", hl = { fg = palette.surface2 } },
  utils.surround({ " ", ""}, nil, Diagnostics),
  { provider = "%=" },
  Git,
  LSPActive,
  utils.surround({ "", ""}, function() return palette.surface2 end, { SidekickCLI, Ruler }),
}
