-- rex/settings/notifications.lua -- Notifications settings.
-- Wired up by settings/init.lua.

return {
    -- In-App + macOS.
    { action = "client.setting.notifications.overview.position", args = { value = "bottom-right" } }, -- Workspace.notificationPosition
    { action = "client.setting.notifications.macos.terminal_notifications", args = { value = true } }, -- Workspace.allowsTerminalNotifications = 1

    -- Program Activity.
    { action = "client.setting.notifications.activity.tab_activity", args = { value = true } },
    { action = "client.setting.notifications.activity.idle_in_activity", args = { value = false } },
    { action = "client.setting.notifications.activity.system_notifications", args = { value = true } },
    { action = "client.setting.notifications.activity.dock_badge", args = { value = true } },
    { action = "client.setting.notifications.activity.sounds", args = { value = true } },
    { action = "client.setting.notifications.activity.sound_volume", args = { value = 1 } },
    { action = "client.setting.notifications.activity.status_working", args = { value = true } }, -- default (true = all activity on), verify
    { action = "client.setting.notifications.activity.status_blocked", args = { value = true } }, -- default (true = all activity on), verify
    { action = "client.setting.notifications.activity.status_error", args = { value = true } }, -- default (true = all activity on), verify
    { action = "client.setting.notifications.activity.status_done", args = { value = true } }, -- default (true = all activity on), verify
}
