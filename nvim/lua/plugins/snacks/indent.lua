-- ╭────────────────────────────────────────────────────────────────╮
-- │                           Snacks.Indent                        │
-- │                                              --- loner 3.24.26 │
-- ╰────────────────────────────────────────────────────────────────╯

return{
  indent = { char = "┆", },
  scope = { char = "┆", underline = true, },
  chunk = {
    enabled = true,
    char = { corner_top = "╭", corner_bottom = "╰", vertical = "┆", },
  },
}
