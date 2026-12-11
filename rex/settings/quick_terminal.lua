-- Settings > Interface > Quick Terminal.

-- UI-only: no client.setting.* actions for Quick Terminal in
-- Rex 1.0.1-preview.2 (verified with rex -C Darkstar actions --json).
-- The experimental.quick_terminal switch graduated and is gone; the
-- remaining Quick Terminal options (Host, Close when focus is lost,
-- Open on, Toolbar, Pin to, Width/Height, Hide during screen sharing,
-- Style, Pane style, Transparency) are set in the Settings UI only.
-- Values observed on this Mac (kept here for reference):
--   Host = This Mac
--   Close when focus is lost = on
--   Open on = Display containing mouse
--   Toolbar = Always show (Workspace.quickTerminalToolbarBehavior = onHover)
--   Pin to = Top (Workspace.quickTerminalPin = top)
--   Width = 100%
--   Height = 100% (Workspace.quickTerminalPinHeightPercent = 100)
--   Hide during screen sharing = on (Workspace.quickTerminalHidesDuringScreenSharing = true)
--   Style = Inherit (Workspace.quickTerminalStyle = custom)
--   Pane style = Compact
--   Transparency = 70% (Workspace.quickTerminalTransparencyPercent = 0)

return {}
