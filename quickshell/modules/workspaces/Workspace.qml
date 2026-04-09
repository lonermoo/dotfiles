pragma ComponentBehavior: Bound

import QtQuick
import qs.core
import qs.services

// Workspace: 单个工作区指示器组件
// 显示工作区状态，支持点击切换
Rectangle {
  id: workspaceId

  required property var ws
  required property int activeWsId

  // 是否为当前活动工作区
  readonly property bool isActive: activeWsId === ws.id

  // 宽度：活动时较宽，空闲时较窄
  width: isActive ? 42 : 14
  height: Theme.fonts.sizeSmall + 2

  radius: height / 2

  // 颜色：根据状态显示不同颜色
  // 活动：蓝色 | 非活动：覆盖层2
  color: isActive ? Theme.colors.blue : Theme.colors.overlay2

  // 点击事件：切换到目标工作区
  MouseArea {
    anchors.fill: parent
    cursorShape: Qt.PointingHandCursor

    onClicked: {
        if (workspaceId.ws.id !== workspaceId.activeWsId) {
        Hypr.dispatch(`workspace ${workspaceId.ws.id}`);
      }
    }
  }

  // 颜色过渡动画
  Behavior on color {
    ColorAnimation {
      duration: 200
      easing.type: Easing.InOutQuad
    }
  }

  // 宽度过渡动画
  Behavior on width {
    NumberAnimation {
      duration: 200
      easing.type: Easing.InOutQuad
    }
  }
}
