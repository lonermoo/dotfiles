-- ╭────────────────────────────────────────────────────────────────╮
-- │                       Hyprland - rules                         │
-- │                                              --- loner 5.18.26 │
-- ╰────────────────────────────────────────────────────────────────╯

-- 抑制最大化事件
local suppressMaximizeRule = hl.window_rule({
  name  = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

-- 修复 XWayland 拖拽问题
hl.window_rule({
  name  = "fix-xwayland-drags",
  match = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },

  no_focus = true,
})

-- 禁用特定图层的动画
local overlayLayerRule = hl.layer_rule({
  name  = "no-anim-overlay",
  match = { namespace = "^my-overlay$" },
  no_anim = true,
})
overlayLayerRule:set_enabled(true)

-- 定位 Hyprland 运行对话框
hl.window_rule({
  name  = "move-hyprland-run",
  match = { class = "hyprland-run" },
  move  = "20 monitor_h-120",
  float = true,
})


hl.window_rule({
  name = "imv-rule",
  match = { class = "imv" },
  float = true,
  center = true,
  size = "900 600",
})

hl.window_rule({
  name = "waypaper-rule",
  match = { class = "waypaper" },
  float = true,
  center = true,
  size = "900 600",
})

hl.window_rule({
  name = "clipse-rule",
  match = { class = "clipse" },
  float = true,
  center = true,
  size = "620 650",
})

hl.window_rule({
  name = "nautilus-rule",
  match = { class = "org.gnome.Nautilus" },
  float = true,
  center = true,
  size = "900 600",
})

hl.window_rule({
  name = "xdg-desktop-portal-gtk-rule",
  match = { class = "xdg-desktop-portal-gtk" },
  float = true,
  center = true,
  size = "900 600",
})

hl.window_rule({
  name = "clash-rule",
  match = { class = "clash-verge" },
  float = true,
  center = true,
  size = "900 600",
})

hl.window_rule({
  match = { class = "wechat" },
  float = true,
  no_blur = true,
  decorate = false,
})

hl.window_rule({
  match = {
    class = "wechat",
    title = "微信",
  },
  decorate = true,
})
