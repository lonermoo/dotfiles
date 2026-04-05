-- ╭────────────────────────────────────────────────────────────────╮
-- │                            nvim options                        │
-- │                                              --- loner 2.12.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 检测 Nerd Font（如未安装 Nerd Font，请手动设为 false）
vim.g.have_nerd_font = true

-- 行号
vim.opt.number = true
-- 相对行号
vim.opt.relativenumber = true
-- 默认行号宽度
vim.opt.numberwidth = 2
-- 始终显示字符列
vim.opt.signcolumn = "yes"

-- 按键等待时间
vim.opt.timeout = true
vim.opt.timeoutlen = 1000

-- 缩进
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- 智能缩进
vim.opt.expandtab = true
vim.opt.smarttab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- 不区分大小写
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- 字符包裹和自动折行
vim.opt.wrap = false
vim.opt.breakindent = true
vim.opt.showbreak = "↳ "

-- 自动切换目录
vim.opt.autochdir = true

-- 匹配外部修改
vim.opt.autoread = true

-- 撤销持久化
vim.opt.undofile = true

-- 模式转换提示
vim.opt.showmode = false

-- 高亮当前行
vim.opt.cursorline = true
-- 只高亮数字
vim.opt.cursorlineopt = "number"

-- 光标上下保留的最小行数
vim.opt.scrolloff = 5

-- 鼠标设置
vim.opt.mouse = "a"

-- 系统剪贴板
vim.opt.clipboard:append("unnamedplus")

-- 终端真彩色
vim.opt.termguicolors = true

-- 减少内部更新时间
vim.opt.updatetime = 300

-- 新窗口在右和下打开
vim.opt.splitright = true
vim.opt.splitbelow = true

-- 设置Neovim如何显示空白字符
vim.opt.list = true
vim.opt.listchars = { tab = "▸ ", trail = "·", nbsp = "␣" }
vim.opt.fillchars:append { eob = " " }

-- 实时预览
vim.opt.inccommand = "split"

-- 边框设置
vim.opt.winborder = "rounded"

-- 全局开启 confirm 选项
vim.opt.confirm = true

-- 添加 ' - ' 词语
vim.opt.iskeyword:append("-")

-- 追加跨行移动
vim.opt.whichwrap:append("<,>,[,],h,l")
