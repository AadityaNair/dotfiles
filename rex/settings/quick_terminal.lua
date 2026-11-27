-- Settings > Interface > Quick Terminal.

-- UI-only (no setting actions yet -- add when they land; re-check with
-- rex -C Darkstar actions --json). Values read off Settings > Interface >
-- Quick Terminal on this Mac:
--   Host = This Mac
--   Close when focus is lost = on
--   Open on = Display containing mouse
--   Toolbar = Always show
--   Pin to = Top
--   Width = 100%
--   Height = 100%
--   Hide during screen sharing = on
--   Style = Inherit
--   Pane style = Compact
--   Transparency = 70%

-- Experiment switch (the only pinnable setting).
return {
    { action = "client.setting.developer.experimental.quick_terminal", args = { value = true } },
}
