import QtQuick
import Quickshell
import qs.styles

PanelWindow {
    screen: Quickshell.screens[0]
    anchors {
        top: true
        bottom: true
        right: true
    }
    implicitWidth: Sizes.appDrawerZone
    color: "transparent"
    Rectangle {
        anchors.fill: parent
        color: Colors.white
        border.width: 1
        border.color: Colors.red
    }
}
