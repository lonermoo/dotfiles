import Quickshell.Io

JsonObject {
    property int thickness: 5
    property int rounding: 12

    readonly property int minThickness: 2
    readonly property int clampedThickness: Math.max(minThickness, thickness)
}