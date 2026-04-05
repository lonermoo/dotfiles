-- ╭────────────────────────────────────────────────────────────────╮
-- │                       treesitter Config                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },
})

-- 预装解析器
require("nvim-treesitter").install({
  "c", "lua", "regex", "bash", "vim", "vimdoc", "json", "markdown", "markdown_inline",
  "python","css", "html", "javascript", "latex", "norg", "scss", "svelte", "tsx", "typst", "vue"
})

-- 高亮 + 按需安装
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    -- 查询当前文件的语言类型
    local lang = vim.treesitter.language.get_lang(args.match) or args.match
    -- 当没有语言类型时不做任何操作
    if not lang then
      return
    end

    -- 如果当前语言类型可以安装，且没有在已安装的语言列表中时
    local stable_langs = require("nvim-treesitter").get_available(1)
    if vim.tbl_contains(stable_langs, lang) then
      local installed = require("nvim-treesitter").get_installed("parsers")
      if not vim.tbl_contains(installed, lang) then
        -- 安装语言解析器
        require("nvim-treesitter").install(lang)
      end
    end

    -- 尝试加载解析器并启动高亮
    if vim.treesitter.language.add(lang) then
      vim.treesitter.start(args.buf, lang)
    end
  end,
})

