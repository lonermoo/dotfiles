pragma ComponentBehavior: Bound

import QtQuick
import qs.core
import qs.services

// ClockWidget: 时钟组件
// 显示当前系统时间，带圆角边框样式
Rectangle {
  id: clockWidgetId

  // 内边距配置
  readonly property int paddingTop: 6
  readonly property int paddingBottom: 6
  readonly property int paddingLeft: 8
  readonly property int paddingRight: 8
  readonly property int borderWidth: 1

  // 根据内容自动计算尺寸
  implicitWidth: contentId.implicitWidth + paddingLeft + paddingRight + borderWidth * 2
  implicitHeight: Theme.fonts.sizeSmall + paddingTop + paddingBottom + borderWidth * 2

  // 样式配置
  color: Theme.colors.base
  radius: 8
  border.width: borderWidth
  border.color: Theme.colors.overlay1

  // 时间文本显示
  Text {
    id: contentId

    anchors.centerIn: parent

    text: Time.time
    color: Theme.colors.text
    font.family: Theme.fonts.family
    font.pixelSize: Theme.fonts.sizeSmall
    font.bold: true
  }
}
