-- rex/settings/themes.lua -- Themes settings groups.
-- Each entry is { name, title, settings }. Wired up by settings/init.lua.

return {
    {
        name = "themes",
        title = "Themes (dark id custom-3D51F411-… = flexoki-dark)",
        settings = {
            { action = "client.setting.themes.light.palette", args = { value = "merino-light" } }, -- Workspace.lightThemeID
            { action = "client.setting.themes.light.extended_palette", args = { value = false } }, -- default, verify in Settings UI
            { action = "client.setting.themes.dark.palette", args = { value = "flexoki-dark" } }, -- Workspace.darkThemeID
            { action = "client.setting.themes.dark.extended_palette", args = { value = false } }, -- default, verify in Settings UI
        },
    },
}
