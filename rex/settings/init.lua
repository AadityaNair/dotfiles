-- rex/settings/init.lua -- imports every component and applies them.
-- Docs: Lua API rex.client.queue, Custom Actions > Calling Other Actions,
--   Mac Settings + Mac Actions references. Config > Splitting Configuration
--   (require loads sibling files; dotted requires map to this folder).
--
-- There is NO client.setup() table. Appearance, theme, font, padding etc.
-- are client *actions* (client.setting.*, client.theme.*, …). Each
-- settings/*.lua file returns an array of groups
-- ({ name, title, settings }), this file flattens them into SETTINGS and
-- applies them via helpers.apply_client_settings in apply_settings below.
-- Run it with the bound key, or:
--   rex do apply_settings                  (all 85)
--   rex do apply_settings group=terminal    (prefix match on group name)
-- (needs a connected client with Remote Control on -- it is on here).
--
-- Coverage: all 85 client.setting.* actions reported by
--   rex -C Darkstar actions --json   (Rex 0.1.0-preview.35).
-- Every value is either the CURRENT LIVE value picked up from this Mac
-- (defaults read com.superlogical.rex, Workspace.* keys -- noted per entry)
-- or, where the value is not stored in defaults, the factory default marked
-- "default, verify in Settings UI".
-- Arg shapes verified against the actions JSON.

local helpers = require("helpers")

-- Ordered: one module per Settings screen. Each module returns an array of
-- groups; group names are the apply_settings filter keys.
local GROUPS = {}
for _, mod in ipairs({
    "settings.notifications",
    "settings.interface",
    "settings.themes",
    "settings.terminal",
    "settings.remote_hosts",
    "settings.developer",
}) do
    for _, group in ipairs(require(mod)) do
        GROUPS[#GROUPS + 1] = group
    end
end

-- Flat list in group order, for helpers.apply_client_settings.
local SETTINGS = {}
for _, group in ipairs(GROUPS) do
    for _, s in ipairs(group.settings) do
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
    description = "Queues every entry in settings/ (see settings/init.lua). Pass group=<name> to apply one group (e.g. group=terminal_selection, or group=terminal for all terminal_* groups).",
    category = "Settings",
    keywords = "settings apply pinned client group",
    run = function(_ctx, args)
        local group_filter = args and args.group
        if group_filter == nil or group_filter == "" then
            helpers.apply_client_settings(SETTINGS)
            return
        end
        local picked = {}
        for _, group in ipairs(GROUPS) do
            if group.name == group_filter or group.name:find(group_filter, 1, true) == 1 then
                for _, s in ipairs(group.settings) do
                    picked[#picked + 1] = s
                end
            end
        end
        if #picked == 0 then
            error("unknown group: " .. tostring(group_filter))
        end
        helpers.apply_client_settings(picked)
    end,
})
