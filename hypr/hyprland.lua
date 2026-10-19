-- ╭────────────────────────────────────────────────────────────────╮
-- │                        Hyprland Config                         │
-- │                                              --- loner 5.18.26 │
-- ╰────────────────────────────────────────────────────────────────╯

hl.monitor({ output = "DP-1", mode = "1366x768@60", position = "0x0", scale = "1", })

hl.on("hyprland.start", function ()
  hl.exec_cmd("waybar")
  hl.exec_cmd("mako")
  hl.exec_cmd("fcitx5")
  hl.exec_cmd("nm-applet")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("clipse -listen")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

require("core.env")
require("core.permission")
require("core.keyboard")
require("core.rules")
require("core.animations")
require("core.workspace")

hl.config({
  general = {
    gaps_in = 2,
    gaps_out = 5,
    border_size = 2,
    col = {
      active_border = "rgba(cefeffce)",
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    layout = "scrolling",
  },

  decoration = {
    rounding = 12,
    rounding_power = 10.0,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    fullscreen_opacity = 1.0,

    -- 背景模糊
    blur = {
      enabled = true,
      size = 8,
      passes = 1,
      vibrancy = 0.1696,
      popups = true,
    },

    -- 窗口阴影
    shadow = {
      enabled = false,
      range = 4,
      render_power = 3,
      color = "rgba(d3f2f2cc)",
      color_inactive = "rgba(595959aa)",
    },
  },

  animations = {
    enabled = true,
  },
})

hl.config({
  dwindle = {
    preserve_split = true,
  },
})

hl.config({
  master = {
    new_status = "master",
  },
})

hl.config({
  scrolling = {
    -- 单窗口默认不全屏
    fullscreen_on_one_column = true,
    -- 打开的默认宽度
    column_width = 0.8,
    explicit_column_widths = "0.5, 0.8, 1.0",
  },
})

hl.config({
  misc = {
    force_default_wallpaper = 2,
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
  },
})

hl.config({
  input = {
    kb_layout  = "us",
    kb_variant = "",
    kb_model   = "",
    kb_options = "",
    kb_rules   = "",

    accel_profile = "flat",
    sensitivity = 0,
    numlock_by_default = true,

    -- 鼠标焦点移动时，不会自动聚焦鼠标所在窗口
    follow_mouse = 2,
    -- 鼠标焦点平铺/浮动时改变焦点
    float_switch_override_focus = 2,

    touchpad = {
      natural_scroll = false,
      scroll_factor = 0.5,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace"
})

hl.device({
  name = "dlla70a:00-06cb:7621-touchpad",
  enabled = false,
})
