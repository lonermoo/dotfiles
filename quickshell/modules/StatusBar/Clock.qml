pragma ComponentBehavior: Bound

import QtQuick
import qs.styles
import qs.services

Rectangle {
    id: clockWidgetId

    // 自动计算尺寸
    implicitWidth: contentId.implicitWidth + Sizes.borderComponent * 2
    implicitHeight: Sizes.windowStatusBar

    // 样式配置
    // color: Colors.white
    color: "transparent"
    // radius: height / 2

    // 时间文本显示
    Text {
        id: contentId
        anchors.centerIn: parent
        text: Time.time
        color: Colors.base
        renderType: Text.NativeRendering
        font.family: Sizes.family
        font.pixelSize: Sizes.sizeSmall
        font.bold: true
    }
}
