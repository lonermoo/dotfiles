pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Hyprland
import QtQuick

// Hypr: Hyprland 工作区服务单例
// 提供 Hyprland IPC 通信，获取工作区状态和切换工作区
Singleton {
    id: hyprServiceId

    // 当前所有工作区列表
    readonly property var workspaces: Hyprland.workspaces
    // 当前聚焦的工作区对象
    readonly property HyprlandWorkspace focusedWorkspace: Hyprland.focusedWorkspace
    // 当前聚焦的工作区 ID
    // readonly property int activeWsId: (focusedWorkspace?.id ?? 1) ?? 1
    readonly property int activeWsId: focusedWorkspace ? focusedWorkspace.id : 1

    // 向 Hyprland 发送 IPC 命令
    function dispatch(command: string): void {
        Hyprland.dispatch(command);
    }
}
