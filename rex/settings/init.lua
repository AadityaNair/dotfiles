-- rex/settings/init.lua -- imports every component and applies them.
-- Docs: Lua API rex.client.queue, Custom Actions > Calling Other Actions,
--   Mac Settings + Mac Actions references. Config > Splitting Configuration
--   (require loads sibling files; dotted requires map to this folder).
--
-- There is NO client.setup() table. Appearance, theme, font, padding etc.
-- are client *actions* (client.setting.*, client.theme.*, …). Each
-- settings/*.lua file returns a plain list of settings, this file flattens
-- them into SETTINGS and applies them in apply_settings below. Run it with
-- the bound key, or:
--   rex do apply_settings
-- (needs a connected client with Remote Control on -- currently OFF on
-- this Mac (rex.client.remoteControl = false); turn it on in Settings >
-- General to run apply_settings).
--
-- Coverage: all 85 client.setting.* actions reported by
--   rex -C Darkstar actions --json   (Rex 1.0.1-preview.2). Values were
-- picked up from this Mac where observable (Workspace.* in
-- ~/Library/Preferences/com.superlogical.rex.plist); the rest are factory
-- defaults -- verify in Settings UI before applying to a fresh machine.
-- Since 0.1.0-preview.35: added inactive_panes.content_opacity,
-- inactive_panes.surface_opacity, tab_closing.last_tab; renamed
-- gestures.use_gestures -> keyboard_trackpad.use_gestures; removed
-- appearance.glass, active_panes.fade, active_panes.inactive_window,
-- developer.experimental.quick_terminal (graduated to UI-only).

-- Ordered: one module per Settings screen. Each module returns a plain
-- list of settings.
local SETTINGS = {}
for _, mod in ipairs({
    "settings.notifications",
    "settings.interface",
    "settings.quick_terminal",
    "settings.themes",
    "settings.terminal",
    "settings.remote_hosts",
    "settings.developer",
}) do
    for _, s in ipairs(require(mod)) do
        SETTINGS[#SETTINGS + 1] = s
    end
end

-- Outside this folder (no client.setting.* action, so not pinnable here):
--   Workspace.* keys with no setting counterpart: interfaceStyle,
--   sidebarCollapsed/Position, tabBarEdge, tabStyle, showsPaneHeaders,
--   tabIconTintMode, activityGrouping(+ResetToPriority), unreadMarks,
--   programActivitySeen, lastFocusedSession, customThemes blob, etc.
--   Imperative client actions (used directly, not pinned): client.theme.change,
--   client.font.increase/decrease/reset (bound in keybindings.lua),
--   client.settings (opens Settings UI), client.tab_style.toggle, etc.

rex.action({
    name = "apply_settings",
    title = "Apply Pinned Client Settings",
    description = "Queues every entry in settings/ (see settings/init.lua).",
    category = "Settings",
    keywords = "settings apply pinned client",
    run = function(_, _)
        -- Must queue inside run (or another client context): rex.client.queue
        -- needs the client that ran the action. Raises on the first failure
        -- (unknown action, no client), so a half-applied list is loud.
        for _, s in ipairs(SETTINGS) do
            rex.client.queue(s.action, s.args)
        end
    end,
})
