-- rex/settings/notifications.lua -- Notifications settings groups.
-- Each entry is { name, title, settings }. Wired up by settings/init.lua.

return {
    {
        name = "notifications_inapp",
        title = "Notifications > In-App + macOS",
        settings = {
            { action = "client.setting.notifications.overview.position", args = { value = "bottom-right" } }, -- Workspace.notificationPosition
            { action = "client.setting.notifications.macos.terminal_notifications", args = { value = true } }, -- Workspace.allowsTerminalNotifications = 1
        },
    },
    {
        name = "notifications_activity",
        title = "Notifications > Program Activity",
        settings = {
            { action = "client.setting.notifications.activity.tab_activity", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.idle_in_activity", args = { value = false } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.system_notifications", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.dock_badge", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.sounds", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.sound_volume", args = { value = 1 } }, -- default, verify in Settings UI
            { action = "client.setting.notifications.activity.status_working", args = { value = true } }, -- default (true = all activity on), verify
            { action = "client.setting.notifications.activity.status_blocked", args = { value = true } }, -- default (true = all activity on), verify
            { action = "client.setting.notifications.activity.status_error", args = { value = true } }, -- default (true = all activity on), verify
            { action = "client.setting.notifications.activity.status_done", args = { value = true } }, -- default (true = all activity on), verify
        },
    },
}
