pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

Singleton {
    readonly property string family: "monospace"
    readonly property int sizeSmall: 12

    readonly property int windowStatusBar: 30
    readonly property int windowLauncher: 5
    readonly property int windowConsole: 5
    readonly property int windowApplication: 5
    readonly property int radiusCorner: 16
    readonly property int borderMiddle: 1
    readonly property int borderComponent: 1
}
