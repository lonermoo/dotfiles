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
	git_del = utils.get_highlight("diffDeleted").fg,
	git_add = utils.get_highlight("diffAdded").fg,
	git_change = utils.get_highlight("diffChanged").fg,
}

--       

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
  init = function (self)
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
        return self.icon and ( " " .. self.icon .. " ")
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
    self.errors = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
    self.warnings = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
    self.hints = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })
    self.info = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO })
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
    hl = { fg = colors.diag_warn , bg = nil},
  },
  {
    provider = function(self)
      return self.info > 0 and (self.info_icon .. self.info .. " ")
    end,
    hl = { fg = colors.diag_info , bg = nil},
  },
  {
    provider = function(self)
      return self.hints > 0 and (self.hint_icon .. self.hints)
    end,
    hl = { fg = colors.diag_hint , bg = nil},
  },
}

local Git = {
  condition = conditions.is_git_repo,
  init = function(self)
    self.status_dict = vim.b.gitsigns_status_dict
    self.has_changes = self.status_dict.added ~= 0 or self.status_dict.removed ~= 0 or self.status_dict.changed ~= 0
  end,
  { provider = "", hl = { fg = palette.surface2 } },
  {
    provider = function(self)
      return "  " .. self.status_dict.head .. " "
    end,
    hl = { fg = palette.yellow, bg = palette.surface2, bold = true },
  },
  {
    provider = function(self)
      local count = self.status_dict.added or 0
      return count > 0 and (" " .. count .. " ")
    end,
    hl = { fg = colors.git_add, bg = palette.surface2, bold = true },
  },
  {
    provider = function(self)
      local count = self.status_dict.removed or 0
      return count > 0 and (" " .. count .. " ")
    end,
    hl = { fg = colors.git_del, bg = palette.surface2, bold = true },
  },
  {
    provider = function(self)
      local count = self.status_dict.changed or 0
      return count > 0 and (" " .. count .. " ")
    end,
    hl = { fg = colors.git_change, bg = palette.surface2, bold = true },
  },
  { provider = "", hl = { fg = palette.surface2 } },
}

local LSPActive = {
  condition = conditions.lsp_attached,
  provider = function()
    local clients = vim.lsp.get_clients({ bufnr = 0 })
    local names = {}
    for _, client in ipairs(clients) do
      table.insert(names, client.name)
    end
    return "  " .. table.concat(names, ", ") .. " "
  end,
  hl = { fg = palette.mauve, bold = true },
}

local Ruler = {
  provider = " %L/%l:%c ",
  hl = { fg = palette.pink, bold = true },
}

vim.opt.laststatus = 3

return {
  utils.surround( { "", ""}, function() return palette.surface2 end, Mode ),
  utils.insert( FileNameBlock, FileIcon, FileName, FileFlags ),
  { provider = "", hl = { fg = palette.surface2 } },
  utils.surround( { " ", ""}, nil, Diagnostics ),
  { provider = "%=" },
  Git,
  LSPActive,
  utils.surround( { "", ""}, function() return palette.surface2 end, Ruler ),
}
