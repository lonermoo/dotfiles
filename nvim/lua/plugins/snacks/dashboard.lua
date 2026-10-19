-- ╭────────────────────────────────────────────────────────────────╮
-- │                        Snacks.Dashboard                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

-- local header = [[
--  ████                                        
-- ░░███                                        
--  ░███   ██████  ████████    ██████  ████████ 
--  ░███  ███░░███░░███░░███  ███░░███░░███░░███
--  ░███ ░███ ░███ ░███ ░███ ░███████  ░███ ░░░ 
--  ░███ ░███ ░███ ░███ ░███ ░███░░░   ░███     
--  █████░░██████  ████ █████░░██████  █████    
-- ░░░░░  ░░░░░░  ░░░░ ░░░░░  ░░░░░░  ░░░░░     
-- ]]

local header = [[
██╗      ██████╗ ███╗   ██╗███████╗██████╗ 
██║     ██╔═══██╗████╗  ██║██╔════╝██╔══██╗
██║     ██║   ██║██╔██╗ ██║█████╗  ██████╔╝
██║     ██║   ██║██║╚██╗██║██╔══╝  ██╔══██╗
███████╗╚██████╔╝██║ ╚████║███████╗██║  ██║
╚══════╝ ╚═════╝ ╚═╝  ╚═══╝╚══════╝╚═╝  ╚═╝
]]

return{
  preset = {
    keys = {
      { icon = " ", key = "f", desc = "查找文件", action = ":lua Snacks.picker.smart()" },
      { icon = " ", key = "o", desc = "查找历史", action = ":lua Snacks.picker.recent()" },
      { icon = " ", key = "e", desc = "新建文件", action = ":enew" },
      { icon = " ", key = "q", desc = "退出", action = ":qa" },
    },
    header = header,
  },
  formats = {
    key = function(item)
      return { { "[", hl = "special" }, { item.key, hl = "key" }, { "]", hl = "special" } }
    end,
  },
  sections = {
    { section = "header" },
    { icon = " ", title = "Keymaps", section = "keys", indent = 2, padding = 1 },
    { icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
    { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
  },
}
