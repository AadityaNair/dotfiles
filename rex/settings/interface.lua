-- rex/settings/interface.lua -- Interface settings groups.
-- Each entry is { name, title, settings }. Wired up by settings/init.lua.

return {
    {
        name = "interface_appearance",
        title = "Interface > Appearance (scheme: auto|light|dark; style: glass|classic)",
        settings = {
            { action = "client.setting.interface.appearance.scheme", args = { value = "auto" } }, -- default, verify in Settings UI
            { action = "client.setting.interface.appearance.style", args = { value = "glass" } }, -- default, verify in Settings UI
            { action = "client.setting.interface.appearance.tint", args = { value = true } }, -- default (Workspace.interfaceStyle = useTheme), verify
            { action = "client.setting.interface.appearance.glass", args = { value = false } }, -- default, verify in Settings UI
        },
    },
    {
        name = "interface_toolbar_tabs",
        title = "Interface > Toolbar / Tabs",
        settings = {
            { action = "client.setting.interface.toolbar.layout", args = { value = "above" } }, -- Workspace.tabBarEdge = top
            { action = "client.setting.interface.toolbar.auto_hide_toolbar", args = { value = "always_show" } }, -- Workspace.toolbarBehavior
            { action = "client.setting.interface.tab_behavior.fill", args = { value = false } }, -- Workspace.tabsFillAvailableSpace = 0
            { action = "client.setting.interface.tabs.color", args = { value = "active_panes" } }, -- Workspace.tabIconColorMode
            { action = "client.setting.interface.tabs.shell_icon_theme", args = { value = "theme" } }, -- Workspace.shellIconTheme = themed
            { action = "client.setting.interface.tabs.count", args = { value = 2 } }, -- Workspace.tabIconCount
        },
    },
    {
        name = "interface_panes_padding",
        title = "Interface > Panes / Padding",
        settings = {
            { action = "client.setting.interface.panes.density", args = { value = "compact" } }, -- Workspace.paneDensity
            { action = "client.setting.interface.panes.headers", args = { value = "on_hover" } }, -- Workspace.paneHeaderVisibility
            { action = "client.setting.interface.pane_padding.horizontal", args = { value = 0 } }, -- Workspace.terminalPaddingX
            { action = "client.setting.interface.pane_padding.vertical", args = { value = 0 } }, -- default (matches horizontal 0), verify in Settings UI
            { action = "client.setting.interface.pane_padding.color", args = { value = "always" } }, -- Workspace.terminalPaddingColor = extend (off|automatic|always)
            { action = "client.setting.interface.pane_padding.program_background", args = { value = true } }, -- Workspace.tintsPanesWithProgramBackground = 1
        },
    },
    {
        name = "interface_active_pane",
        title = "Interface > Active Pane",
        settings = {
            { action = "client.setting.interface.active_panes.active_border", args = { value = true } }, -- Workspace.showsActivePaneBorder = 1
            { action = "client.setting.interface.active_panes.active_border_color", args = { value = "accent" } }, -- default, verify in Settings UI
            { action = "client.setting.interface.active_panes.active_border_opacity", args = { value = 1 } }, -- default, verify in Settings UI
            { action = "client.setting.interface.active_panes.active_border_animation", args = { value = "fade" } }, -- Workspace.activePaneBorderTransition
            { action = "client.setting.interface.active_panes.fade", args = { value = "off" } }, -- Workspace.inactivePaneFadeMode = none
            { action = "client.setting.interface.active_panes.inactive_window", args = { value = false } }, -- Workspace.usesStandardInactiveWindowPaneStyles = 0
        },
    },
    {
        name = "interface_focus",
        title = "Interface > Splits & Focus / Gestures / Animation",
        settings = {
            { action = "client.setting.interface.splits_focus.autobalance", args = { value = true } }, -- Workspace.balancesSplitsOnCreation = 1
            { action = "client.setting.interface.splits_focus.focus_follows_mouse", args = { value = true } }, -- Workspace.focusFollowsMouse = 1
            { action = "client.setting.interface.gestures.use_gestures", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.interface.animation.style", args = { value = "natural" } }, -- Workspace.animationStyle
        },
    },
    {
        name = "interface_window",
        title = "Interface > Window (sidebar_text_size is points; swipe: swipe|option_swipe|off)",
        settings = {
            { action = "client.setting.interface.window.sidebar_text_size", args = { value = 13 } }, -- default, verify in Settings UI
            { action = "client.setting.interface.window.window_width", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.interface.window.sidebar_swipe", args = { value = "swipe" } }, -- default, verify in Settings UI
        },
    },
    {
        name = "interface_app_launch",
        title = "Interface > App Icon / Launch",
        settings = {
            { action = "client.setting.interface.app_icon.selection", args = { value = "shell" } }, -- Workspace.appIcon = shell
            { action = "client.setting.interface.app_icon.show_app_icon", args = { value = "dock_and_menu_bar" } }, -- default, verify in Settings UI
            { action = "client.setting.interface.launch.show_window", args = { value = true } }, -- default, verify in Settings UI
        },
    },
}
