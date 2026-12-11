-- Settings > Terminal.

return {
    -- Typography / Advanced Fonts (bold_italic: both|bold_only|italic_only|neither).
    { action = "client.setting.terminal.typography.font", args = { value = "JetBrainsMono Nerd Font Mono" } },
    { action = "client.setting.terminal.typography.style", args = { value = "Regular" } },
    { action = "client.setting.terminal.typography.size", args = { value = 16 } },
    { action = "client.setting.terminal.typography.line_height", args = { value = 0 } },
    { action = "client.setting.terminal.advanced_fonts.ligatures", args = { value = true } },
    { action = "client.setting.terminal.advanced_fonts.smoothing", args = { value = false } },
    { action = "client.setting.terminal.advanced_fonts.bold_italic", args = { value = "both" } },
    { action = "client.setting.terminal.advanced_fonts.character_spacing", args = { value = "0" } },
    { action = "client.setting.terminal.advanced_fonts.fallback_fonts", args = { value = "" } },
    { action = "client.setting.terminal.advanced_fonts.synthesize", args = { value = true } },

    -- Colors / Cursor (blink: off|slow|normal|fast|custom).
    { action = "client.setting.terminal.colors.contrast", args = { value = true } },
    { action = "client.setting.terminal.colors.palette", args = { value = false } },
    { action = "client.setting.terminal.colors.display_p3", args = { value = true } },
    { action = "client.setting.terminal.cursor.style", args = { value = "block" } },
    { action = "client.setting.terminal.cursor.blink", args = { value = "normal" } },
    { action = "client.setting.terminal.cursor.interval", args = { value = 500 } },
    { action = "client.setting.terminal.cursor.force", args = { value = false } },
    { action = "client.setting.terminal.cursor.shaders", args = { value = false } },
    { action = "client.setting.terminal.cursor.shader", args = { value = "sweep" } },

    -- Keyboard / Scrolling / Selection (background: theme|cell_foreground|cell_background).
    { action = "client.setting.terminal.keyboard.option", args = { value = "automatic" } },
    { action = "client.setting.terminal.keyboard.sequence_hints", args = { value = true } },
    { action = "client.setting.terminal.scrolling.smooth", args = { value = true } },
    { action = "client.setting.terminal.resizing.smooth", args = { value = true } },
    { action = "client.setting.terminal.selection.copy_on_select", args = { value = true } },
    { action = "client.setting.terminal.selection.foreground", args = { value = "theme" } },
    { action = "client.setting.terminal.selection.background", args = { value = "theme" } },
    { action = "client.setting.terminal.selection.corners", args = { value = true } },
    { action = "client.setting.terminal.selection.play_animation_on_copy", args = { value = true } },

    -- Links / Path Browser / Titles / Shell (custom_schemes: ask|always|never).
    { action = "client.setting.terminal.links.custom_schemes", args = { value = "ask" } },
    { action = "client.setting.terminal.path_browser.recent_paths", args = { value = false } },
    { action = "client.setting.terminal.titles.prefer_generated", args = { value = false } },
    { action = "client.setting.terminal.shell.command", args = { value = "" } },
}
