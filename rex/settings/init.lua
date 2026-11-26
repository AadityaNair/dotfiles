-- rex/settings/init.lua -- imports every component and applies them.
-- Docs: Lua API rex.client.queue, Custom Actions > Calling Other Actions,
--   Mac Settings + Mac Actions references. Config > Splitting Configuration
--   (require loads sibling files; dotted requires map to this folder).
--
-- There is NO client.setup() table. Appearance, theme, font, padding etc.
-- are client *actions* (client.setting.*, client.theme.*, …). Each
-- settings/*.lua file returns an array of groups
-- ({ name, title, settings }), this file flattens them into SETTINGS and
-- applies them in apply_settings below. Run it with the bound key, or:
--   rex do apply_settings
-- (needs a connected client with Remote Control on -- it is on here).
--
-- Coverage: all 85 client.setting.* actions reported by
--   rex -C Darkstar actions --json   (Rex 0.1.0-preview.35).
-- Every value is either the CURRENT LIVE value picked up from this Mac
-- (defaults read com.superlogical.rex, Workspace.* keys -- noted per entry)
-- or, where the value is not stored in defaults, the factory default marked
-- "default, verify in Settings UI".
-- Arg shapes verified against the actions JSON.

-- Ordered: one module per Settings screen.
local SETTINGS = {}
for _, mod in ipairs({
    "settings.notifications",
    "settings.interface",
    "settings.themes",
    "settings.terminal",
    "settings.remote_hosts",
    "settings.developer",
}) do
    for _, group in ipairs(require(mod)) do
        for _, s in ipairs(group.settings) do
            SETTINGS[#SETTINGS + 1] = s
        end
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
    run = function(_ctx, _args)
        -- Must queue inside run (or another client context): rex.client.queue
        -- needs the client that ran the action. Raises on the first failure
        -- (unknown action, no client), so a half-applied list is loud.
        for _, s in ipairs(SETTINGS) do
            rex.client.queue(s.action, s.args)
        end
    end,
})
