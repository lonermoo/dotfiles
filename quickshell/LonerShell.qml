import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.modules
import qs.modules.workspaces

Scope {
  PanelWindow {
    id: rootPanelId
    anchors { top: true; left: true; right: true }
    implicitHeight: 30

    Rectangle {
      anchors.fill: parent
      color: "#1e1e2e"

      RowLayout {
        anchors.fill: parent

        // 左侧区域容器
        RowLayout {
          Layout.alignment: Qt.AlignLeft
          spacing: 8

          Workspaces {
            Layout.alignment: Qt.AlignVCenter
          }

        }

        // 左侧弹性空间
        Item {
          Layout.fillWidth: true
        }

        // 中间区域容器
        RowLayout {
          // 时钟组件 —— 始终居中
          ClockWidget {
            Layout.alignment: Qt.AlignVCenter
          }
        }

        // 右侧弹性空间
        Item {
          Layout.fillWidth: true
        }

        // 右侧区域容器
        RowLayout {
          Layout.alignment: Qt.AlignRight
          spacing: 8
        }
      }
    }
  }
}
