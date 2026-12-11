-- Settings > Interface.

return {
    -- Appearance (scheme: auto|light|dark; style: glass|classic).
    { action = "client.setting.interface.appearance.scheme", args = { value = "auto" } },
    { action = "client.setting.interface.appearance.style", args = { value = "glass" } },
    { action = "client.setting.interface.appearance.tint", args = { value = true } },

    -- Toolbar / Tabs / Closing.
    { action = "client.setting.interface.toolbar.layout", args = { value = "above" } },
    { action = "client.setting.interface.toolbar.auto_hide_toolbar", args = { value = "always_show" } },
    { action = "client.setting.interface.tab_behavior.fill", args = { value = false } },
    { action = "client.setting.interface.tab_closing.last_tab", args = { value = "close_session" } },
    { action = "client.setting.interface.tabs.color", args = { value = "active_panes" } },
    { action = "client.setting.interface.tabs.shell_icon_theme", args = { value = "theme" } },
    { action = "client.setting.interface.tabs.count", args = { value = 2 } },

    -- Panes / Padding.
    { action = "client.setting.interface.panes.density", args = { value = "compact" } },
    { action = "client.setting.interface.panes.headers", args = { value = "on_hover" } },
    { action = "client.setting.interface.pane_padding.horizontal", args = { value = 0 } },
    { action = "client.setting.interface.pane_padding.vertical", args = { value = 0 } },
    { action = "client.setting.interface.pane_padding.color", args = { value = "always" } },
    { action = "client.setting.interface.pane_padding.program_background", args = { value = true } },

    -- Active Pane.
    { action = "client.setting.interface.active_panes.active_border", args = { value = true } },
    { action = "client.setting.interface.active_panes.active_border_color", args = { value = "accent" } },
    { action = "client.setting.interface.active_panes.active_border_opacity", args = { value = 1 } },
    { action = "client.setting.interface.active_panes.active_border_animation", args = { value = "fade" } },

    -- Inactive Panes (opacity 0-1; 1 = fully opaque, no fade).
    { action = "client.setting.interface.inactive_panes.content_opacity", args = { value = 1 } },
    { action = "client.setting.interface.inactive_panes.surface_opacity", args = { value = 1 } },

    -- Splits & Focus / Trackpad / Animation.
    { action = "client.setting.interface.splits_focus.autobalance", args = { value = true } },
    { action = "client.setting.interface.splits_focus.focus_follows_mouse", args = { value = true } },
    { action = "client.setting.interface.keyboard_trackpad.use_gestures", args = { value = true } },
    { action = "client.setting.interface.animation.style", args = { value = "natural" } },

    -- Window (sidebar_text_size is points; swipe: swipe|option_swipe|off).
    { action = "client.setting.interface.window.sidebar_text_size", args = { value = 13 } },
    { action = "client.setting.interface.window.window_width", args = { value = true } },
    { action = "client.setting.interface.window.sidebar_swipe", args = { value = "swipe" } },

    -- App Icon / Launch.
    { action = "client.setting.interface.app_icon.selection", args = { value = "shell" } },
    { action = "client.setting.interface.app_icon.show_app_icon", args = { value = "dock_and_menu_bar" } },
    { action = "client.setting.interface.launch.show_window", args = { value = true } },
}
