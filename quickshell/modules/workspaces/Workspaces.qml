pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import qs.core
import qs.services

// Workspaces: 工作区容器组件
// 显示工作区状态，支持点击切换工作区
Rectangle {
  id: workspacesId

  // 内边距配置
  readonly property int paddingTop: 5
  readonly property int paddingBottom: 5
  readonly property int paddingLeft: 8
  readonly property int paddingRight: 8
  readonly property int borderWidth: 1

  // 根据内容自动计算尺寸
  implicitWidth: layoutId.implicitWidth + paddingLeft + paddingRight + borderWidth * 2
  implicitHeight: layoutId.implicitHeight + paddingTop + paddingBottom + borderWidth * 2

  // 样式配置
  color: Theme.colors.surface
  radius: height / 2
  border.width: borderWidth
  border.color: Theme.colors.overlay1

  // 工作区对象列表（排序后）
  readonly property var wsList: {
    const list = [...Hypr.workspaces.values].sort((a, b) => a.id - b.id);
    // if (list.length === 1 && list[0].id === 1) return [{ id: 1 }, { id: 2 }];
    return list;
  }

  // 工作区数量
  readonly property int wsCount: wsList.length

  // 当前活动的工作区 ID
  readonly property int activeWsId: Hypr.activeWsId

  // 流式布局，容纳所有工作区指示器
  Flow {
    id: layoutId

    anchors.centerIn: parent
    spacing: 4

    // 根据工作区数量动态生成指示器
    Repeater {
      id: repeaterId
      model: wsCount

      Workspace {
        required property int index
        ws: wsList[index]
        activeWsId: workspacesId.activeWsId
      }
    }
  }
}
