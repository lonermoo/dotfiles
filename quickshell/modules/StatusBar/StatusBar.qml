pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
// import Quickshell.Widgets
import qs.styles

PanelWindow {
    id: statusBarId
    anchors { bottom: true; left: true; right: true }
    implicitHeight: Sizes.windowStatusBar
    color: "transparent"

    RowLayout {
        spacing: 8

        Item { Layout.fillWidth: true }

        Clock {
            Layout.topMargin: 2
            Layout.bottomMargin: 2
            Layout.fillHeight: true
        }

        Item { Layout.fillWidth: true }
    }
}
