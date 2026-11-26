-- rex/settings/terminal.lua -- Terminal settings groups.
-- Each entry is { name, title, settings }. Wired up by settings/init.lua.

return {
    {
        name = "terminal_typography",
        title = "Terminal > Typography / Advanced Fonts (bold_italic: both|bold_only|italic_only|neither)",
        settings = {
            { action = "client.setting.terminal.typography.font", args = { value = "JetBrainsMono Nerd Font Mono" } }, -- Workspace.terminalFontName
            { action = "client.setting.terminal.typography.style", args = { value = "Regular" } }, -- default, verify in Settings UI (installed face)
            { action = "client.setting.terminal.typography.size", args = { value = 16 } }, -- Workspace.terminalFontPointSize
            { action = "client.setting.terminal.typography.line_height", args = { value = 0 } }, -- Workspace.terminalCellHeightPercent
            { action = "client.setting.terminal.advanced_fonts.ligatures", args = { value = true } }, -- Workspace.terminalAllowsLigatures = 1
            { action = "client.setting.terminal.advanced_fonts.smoothing", args = { value = false } }, -- Workspace.terminalFontSmoothing = 0
            { action = "client.setting.terminal.advanced_fonts.bold_italic", args = { value = "both" } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.advanced_fonts.character_spacing", args = { value = "0" } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.advanced_fonts.fallback_fonts", args = { value = "" } }, -- default (empty = built-in fallbacks), verify
            { action = "client.setting.terminal.advanced_fonts.synthesize", args = { value = true } }, -- default, verify in Settings UI
        },
    },
    {
        name = "terminal_colors_cursor",
        title = "Terminal > Colors / Cursor (blink: off|slow|normal|fast|custom)",
        settings = {
            { action = "client.setting.terminal.colors.contrast", args = { value = true } }, -- Workspace.terminalImproveTextContrast = 1
            { action = "client.setting.terminal.colors.palette", args = { value = false } }, -- Workspace.terminalUseThemePalette = 0
            { action = "client.setting.terminal.colors.display_p3", args = { value = true } }, -- Workspace.terminalUsesDisplayP3 = 1
            { action = "client.setting.terminal.cursor.style", args = { value = "block" } }, -- Workspace.terminalCursorStyle
            { action = "client.setting.terminal.cursor.blink", args = { value = "normal" } }, -- default; interval below is stored but custom is off, verify
            { action = "client.setting.terminal.cursor.interval", args = { value = 500 } }, -- Workspace.terminalCursorBlinkIntervalMilliseconds (custom interval off)
            { action = "client.setting.terminal.cursor.force", args = { value = false } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.cursor.shaders", args = { value = false } }, -- Workspace.cursorShadersEnabled = 0
            { action = "client.setting.terminal.cursor.shader", args = { value = "sweep" } }, -- Workspace.cursorShader
        },
    },
    {
        name = "terminal_selection",
        title = "Terminal > Keyboard / Scrolling / Selection (background: theme|cell_foreground|cell_background)",
        settings = {
            { action = "client.setting.terminal.keyboard.option", args = { value = "automatic" } }, -- Workspace.terminalOptionKeyBehavior
            { action = "client.setting.terminal.keyboard.sequence_hints", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.scrolling.smooth", args = { value = true } }, -- Workspace.terminalSmoothScrolling = 1
            { action = "client.setting.terminal.resizing.smooth", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.selection.copy_on_select", args = { value = true } }, -- Workspace.terminalCopyOnSelect = 1
            { action = "client.setting.terminal.selection.foreground", args = { value = "theme" } }, -- Workspace.terminalSelectionForeground
            { action = "client.setting.terminal.selection.background", args = { value = "theme" } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.selection.corners", args = { value = true } }, -- Workspace.terminalSelectionRoundedCorners = 1
            { action = "client.setting.terminal.selection.play_animation_on_copy", args = { value = true } }, -- default, verify in Settings UI
        },
    },
    {
        name = "terminal_shell",
        title = "Terminal > Links / Path Browser / Titles / Shell (custom_schemes: ask|always|never)",
        settings = {
            { action = "client.setting.terminal.links.custom_schemes", args = { value = "ask" } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.path_browser.recent_paths", args = { value = true } }, -- default, verify in Settings UI
            { action = "client.setting.terminal.titles.prefer_generated", args = { value = false } }, -- Workspace.prefersGeneratedTitles = 0
            { action = "client.setting.terminal.shell.command", args = { value = "" } }, -- default (empty = default shell), verify
        },
    },
}
