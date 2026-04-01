-- ╭────────────────────────────────────────────────────────────────╮
-- │                         Heirline.Tabline                       │
-- │                                              --- loner 3.25.26 │
-- ╰────────────────────────────────────────────────────────────────╯

local palette = require("catppuccin.palettes").get_palette("mocha")
local utils = require("heirline.utils")
local mini_icons = require("mini.icons")
local colors = {
  active_buf_bg = palette.mauve,
  buf_bg = palette.surface2,
  buf_fg = palette.base,
}

-- 获取 buffer 的文件图标（无颜色）
local FileIcon = {
  init = function(self)
    local filename = self.filename
    self.icon, _ = mini_icons.get("file", filename)
  end,
  provider = function(self)
    return self.icon and (self.icon .. " ") or ""
  end,
}

-- 显示文件名（仅文件名，不含路径）
local TablineFileName = {
  provider = function(self)
    local filename = self.filename
    filename = filename == "" and "[No Name]" or vim.fn.fnamemodify(filename, ":t")
    return filename
  end,
}

-- buffer 状态标志（修改、只读、终端）
local TablineFileFlags = {
  {
    -- 修改状态
    condition = function(self)
      return vim.api.nvim_get_option_value("modified", { buf = self.bufnr })
    end,
    provider = "  ",
  },
  {
    -- 只读或不可修改
    condition = function(self)
      return not vim.api.nvim_get_option_value("modifiable", { buf = self.bufnr })
      or vim.api.nvim_get_option_value("readonly", { buf = self.bufnr })
    end,
    provider = function(self)
      local buftype = vim.api.nvim_get_option_value("buftype", { buf = self.bufnr })
      if buftype == "terminal" then
        return "  "  -- 终端图标
      else
        return "  "  -- 只读图标
      end
    end,
  },
}

-- 文件名区块（包含图标、文件名、状态标志）
local TablineFileNameBlock = {
  init = function(self)
    self.filename = vim.api.nvim_buf_get_name(self.bufnr)
  end,
  hl = function(self)
    if self.is_active then
      -- return { fg = "#94e2d5", bg = "#1e4040", bold = true, italic = true }
      -- return { fg = "#94e2d5", bg = "#1e4040", bold = true, italic = true }
      return { fg = colors.buf_fg, bg = colors.active_buf_bg, bold = true, italic = true }
    end
    return { fg = colors.buf_fg, bg = colors.buf_bg, bold = true }
  end,
  -- 点击切换 buffer
  on_click = {
    callback = function(_, minwid)
      vim.api.nvim_win_set_buf(0, minwid)
    end,
    minwid = function(self)
      return self.bufnr
    end,
    name = "heirline_tabline_buffer_callback",
  },
  FileIcon,           -- 文件图标
  TablineFileName,    -- 文件名
  TablineFileFlags,   -- 状态标志
}

local TablineBufferBlock = utils.surround({ "", " " }, function(self)
  if self.is_active then
    return colors.active_buf_bg
  else
    return colors.buf_bg
  end
end, { TablineFileNameBlock })

-- 获取 buffer 列表的函数
local get_bufs = function()
  return vim.tbl_filter(function(bufnr)
    return vim.api.nvim_get_option_value("buflisted", { buf = bufnr })
  end, vim.api.nvim_list_bufs())
end
-- local get_bufs = function()
--   return vim.tbl_filter(function(bufnr)
--     local buftype = vim.api.nvim_get_option_value("buftype", { buf = bufnr })
--     return vim.api.nvim_get_option_value("buflisted", { buf = bufnr }) and buftype == ""
--   end, vim.api.nvim_list_bufs())
-- end

-- 初始化 buflist 缓存
local buflist_cache = {}

-- 更新缓存并控制 tabline 显示
local update = function()
  local buffers = get_bufs()
  buflist_cache = buffers
  vim.o.showtabline = #buffers > 1 and 2 or 1
end

update()

vim.api.nvim_create_autocmd({ "VimEnter", "UIEnter", "BufAdd", "BufDelete" }, {
  callback = function()
    vim.schedule(update)
  end,
})

-- 使用缓存的 buffer 列表（最后一个 false 禁用内置缓存）
local BufferLine = utils.make_buflist(
  TablineBufferBlock,
  { provider = "  ", hl = { fg = palette.overlay1 } },
  { provider = " ", hl = { fg = palette.overlay1 } },
  function()
    return buflist_cache
  end,
  false
)

return BufferLine
