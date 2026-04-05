-- ╭────────────────────────────────────────────────────────────────╮
-- │                           Snacks.Indent                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

return{
  indent = {
    priority = 1,
    enabled = true,
    char = "┆",
    hl = "SnacksIndent",
  },
  scope = {
    enabled = true,
    priority = 200,
    char = "┆",
    hl = "SnacksIndentScope",
  },

  chunk = {
    enabled = true,
    priority = 200,
    hl = {
      "SnacksIndent1",
      "SnacksIndent2",
      "SnacksIndent3",
      "SnacksIndent4",
      "SnacksIndent5",
      "SnacksIndent6",
      "SnacksIndent7",
      "SnacksIndent8",
    },
    char = {
      corner_top = "╭",
      corner_bottom = "╰",
      horizontal = "─",
      vertical = "┆",
      arrow = ">",
    },
  },
}
