pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

Scope {
    id: root

    required property ShellScreen screen

    ExclusionZone {
        anchors.left: true
    }

    ExclusionZone {
        anchors.top: true
    }

    ExclusionZone {
        anchors.right: true
    }

    ExclusionZone {
        anchors.bottom: true
    }

    component ExclusionZone: PanelWindow {
        screen: root.screen
    }
}
