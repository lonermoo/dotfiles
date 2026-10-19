pragma ComponentBehavior: Bound

import QtQuick
import qs.styles
import qs.services

Rectangle {
    id: workspacesId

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

    // 内边距配置
    readonly property int paddingX: 8
    readonly property int paddingY: 4
    readonly property int borderWidth: 1

    // 根据内容自动计算尺寸
    implicitWidth: rowId.implicitWidth + paddingX * 2 + borderWidth * 2

    // 样式配置
    color: Colors.surface
    radius: height / 2
    border.width: borderWidth
    border.color: Colors.overlay1

    // 流式布局
    Row {
        id: rowId
        anchors.fill: parent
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
