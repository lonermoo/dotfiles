pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Shapes
import Quickshell
import "../styles"

Item {
    component PanelBorder: PanelWindow {
        color: "transparent"
    }

    PanelBorder {
        anchors.left: parent.left
        implicitWidth: Sizes.windowConsole
    }
    PanelBorder {
        anchors.right: parent.right
        implicitWidth: Sizes.windowApplication
    }
    PanelBorder {
        anchors.top: parent.top
        implicitHeight: Sizes.windowLauncher
    }
    PanelBorder {
        anchors.bottom: parent.bottom
        implicitHeight: Sizes.windowStatusBar
    }
    // 主面板窗口
    PanelWindow {
        id: mainWinId
        anchors { top: true; bottom: true; left: true; right: true }
        color: "transparent"
        exclusionMode: ExclusionMode.Ignore

        Shape {
            anchors.fill: parent
            preferredRendererType: Shape.CurveRenderer
            ShapePath {
                fillColor: Colors.white
                strokeWidth: 0
                fillRule: ShapePath.OddEvenFill
                PathRectangle {
                    width: mainWinId.width
                    height: mainWinId.height
                }
                PathRectangle {
                    x: Sizes.windowConsole
                    y: Sizes.windowLauncher
                    width: mainWinId.width - Sizes.windowConsole - Sizes.windowApplication
                    height: mainWinId.height - Sizes.windowStatusBar - Sizes.windowLauncher
                    radius: Sizes.radiusCorner
                }
            }
        }
        mask: Region {
            x: Sizes.windowConsole
            y: Sizes.windowLauncher
            width: mainWinId.width - Sizes.windowConsole - Sizes.windowApplication
            height: mainWinId.height - Sizes.windowStatusBar - Sizes.windowLauncher
            intersection: Intersection.Xor
        }
        Rectangle {
            x: Sizes.windowConsole
            y: Sizes.windowLauncher
            width: mainWinId.width - Sizes.windowConsole - Sizes.windowApplication
            height: mainWinId.height - Sizes.windowStatusBar - Sizes.windowLauncher
            color: "transparent"
            radius: Sizes.radiusCorner
            border.width: Sizes.borderMiddle
            border.color: Colors.black
        }
    }
}
