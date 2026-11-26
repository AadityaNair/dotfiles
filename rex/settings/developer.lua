-- rex/settings/developer.lua -- Developer settings.
-- Wired up by settings/init.lua.

return {
    { action = "client.setting.developer.mode.enabled", args = { value = true } }, -- rex.developer-mode-enabled = true in app defaults
    { action = "client.setting.developer.experimental.terminal_anchor", args = { value = "top" } }, -- Workspace.experiments.terminalGridAnchor
    { action = "client.setting.developer.experimental.new_quick_switcher", args = { value = true } }, -- Workspace.experiments.usesNewQuickSwitcher = 1
}
