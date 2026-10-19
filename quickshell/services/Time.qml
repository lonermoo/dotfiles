pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick

// Time: 系统时间服务单例
// 提供实时时间更新，以秒为单位
Singleton {
    id: timeServiceId

    // 当前时间字符串，格式为 HH:mm:ss
    readonly property string time: {
        Qt.formatDateTime(clockId.date, "HH:mm:ss")
    }

    // 系统时钟，以秒为单位更新
    SystemClock {
        id: clockId
        precision: SystemClock.Seconds
    }
}
