pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

Singleton {
  // 颜色配置 - Catppuccin Mocha
  readonly property var colors: QtObject {
    // 基础色
    readonly property color base: "#1e1e2e"       // Base (背景基础色)
    readonly property color surface: "#313244"     // 表面色
    readonly property color mantle: "#181825"      // 深色层
    readonly property color crust: "#11111b"       // 最深层

    // 文本色
    readonly property color text: "#cdd6f4"        // 主要文本
    readonly property color subtext1: "#bac2de"    // 次要文本1
    readonly property color subtext0: "#a6adc8"    // 次要文本0
    readonly property color overlay2: "#9399b2"    // 覆盖层2
    readonly property color overlay1: "#7f849c"    // 覆盖层1
    readonly property color overlay0: "#6c7086"    // 覆盖层0

    // 强调色
    readonly property color blue: "#89b4fa"        // 蓝色
    readonly property color lavender: "#b4befe"    // 淡紫色
    readonly property color sapphire: "#74c7ec"   // 蓝宝石
    readonly property color sky: "#89dceb"        // 天空蓝
    readonly property color teal: "#94e2d5"       // 青色
    readonly property color green: "#a6e3a1"      // 绿色
    readonly property color yellow: "#f9e2af"     // 黄色
    readonly property color peach: "#fab387"      // 桃色
    readonly property color red: "#f38ba8"        // 红色
    readonly property color maroon: "#eba0ac"     // 栗色
    readonly property color pink: "#f5c2e7"       // 粉色
    readonly property color mauve: "#cba6f7"      // 淡紫
    readonly property color flamingo: "#f2cdcd"   // 火烈鸟
    readonly property color rosewater: "#f5e0dc"  // 玫瑰水

    // 黑色和白色
    readonly property color black: "#000000"       // 纯黑
    readonly property color white: "#ffffff"       // 纯白

    // 兼容旧命名
    readonly property color foreground: "#89b4fa"  // 使用蓝色作为前景色
    readonly property color accent: "#cba6f7"      // 淡紫色作为强调色
    readonly property color secondary: "#74c7ec"  // 蓝宝石作为次级色
  }

  // 字体配置
  readonly property var fonts: QtObject {
    readonly property string family: "sans-serif"
    readonly property int sizeSmall: 12
  }
}
