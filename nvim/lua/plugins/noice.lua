-- ╭────────────────────────────────────────────────────────────────╮
-- │                           noice Config                         │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

vim.pack.add({
  { src = "https://github.com/MunifTanjim/nui.nvim", name = "uni" },
  { src = "https://github.com/folke/noice.nvim", name = "noice" },
})

require("noice").setup({
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
    },
    -- signature = { enabled = false },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = false,
    lsp_doc_border = true,
  },
  views = {
    mini = {
      border = "rounded",
      position = {
        row = -2,
      },
    }
  },
  filter = {
    clear = true,
  },
})
