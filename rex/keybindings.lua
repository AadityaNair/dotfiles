-- rex/keybindings.lua -- the complete keymap. Every binding in effect is here.
-- Docs: /rex/docs/customize/keyboard-shortcuts (rex.bind/unbind),
--   key-sequences (">" joins sequence keys), key-modes (removed -- no modes).
-- Valid keys: modifiers (cmd/ctrl/alt/shift) + character or name (enter,
--   escape, tab, space, backspace, delete, arrows, home/end, pageup/pagedown,
--   f1-f12). Write shifted keys unshifted: shift+7, not "&".
--
-- Priority: client defaults < this file < shortcuts set in the app.
-- Shortcuts set in the app win, so in-app keys stay live alongside the
-- leader aliases here (both work; nothing below shadows them):
--   alt+s/r session.new/rename, alt+up/down session.next/previous,
--   alt+a/w tab.new/rename, alt+right/left tab.next/previous (also bound here),
--   alt+\/- split.right/down, alt+. zoom, shift+cmd+[ host.switch,
--   shift+left/right/up/down focus (also bound here), shift+enter float,
--   F10 quick terminal summon, F12 visibility (also bound here).
-- Deliberately NOT rebound here: cmd+t/w/d/n/r etc. were unbound in the app
-- (see the removals in .../com.superlogical.rex/Shortcuts/shortcuts.json)
-- so they fall through to the terminal; rebinding them would fight that.
-- NOTE: f1-f9/f11/f12 below shadow terminal function keys (htop, mc, …).
-- If that bites, unbind the offending key and use the leader alias instead.
-- Debug: rex config check (syntax) + rex -C <label> keymap (merged view).
--
-- Conventions: tmux-parity leader ctrl+a (tmux.conf sets prefix C-a).
-- Single chord outside the leader only where it must win over the terminal
-- (arrows, font size, find, copy mode, F-keys for app chrome).

local function leader(key)
    return "ctrl+a>" .. key
end

-- TMUX PARITY (tmux prefix C-a == leader ctrl+a above; tmux -n = bare key).
-- Complete map of keybindings.tmux: bare tmux keys are bound here even when
-- in-app shortcuts already do the same (same action; both work, app wins).
-- Leader-only Rex extras stay in their sections below the divider.
-- Three tmux habits cannot come over (config cannot override in-app keys):
-- M-Up/M-Down = prev/next session is inverted in-app (alt+up=next,
-- alt+down=previous); prefix+r (reload config) stays session.refresh on
-- leader+r (reload via `rex config reload`); F11 (copy-mode) stays
-- host.switch (copy-mode is alt+p).

-- Sessions.
rex.bind("alt+s", "session.new") -- tmux M-s; same in-app.
rex.bind("alt+r", "session.rename") -- tmux M-r; same in-app.
rex.bind(leader("ctrl+a"), "pane.send_key", { key = "ctrl+a" }) -- tmux send-prefix (prefix C-a twice).
-- (tmux M-Up/M-Down prev/next: inverted in-app, see note above.)

-- Windows (tabs in Rex).
rex.bind("alt+a", "client.tab.new") -- tmux M-a; same in-app.
rex.bind("alt+w", "client.tab.rename") -- tmux M-w; same in-app.
rex.bind("alt+right", "client.tab.next") -- tmux M-Right; same in-app.
rex.bind("alt+left", "client.tab.previous") -- tmux M-Left; same in-app.
rex.bind("shift+f7", "client.tab.move.backward") -- tmux S-F7 swap-window left.
rex.bind("shift+f9", "client.tab.move.forward") -- tmux S-F9 swap-window right.

-- Panes.
rex.bind("alt+\\", "pane.split.right") -- tmux M-\ split -h; same in-app.
rex.bind("alt+-", "pane.split.down") -- tmux M-- split -v; same in-app.
rex.bind("shift+left", "pane.focus.left") -- tmux S-Left; same in-app.
rex.bind("shift+right", "pane.focus.right") -- tmux S-Right; same in-app.
rex.bind("shift+up", "pane.focus.up") -- tmux S-Up; same in-app.
rex.bind("shift+down", "pane.focus.down") -- tmux S-Down; same in-app.
rex.bind("alt+.", "pane.zoom") -- tmux M-.; same in-app.
-- (tmux M-] synchronize-panes, M-l next-layout: no Rex equivalent, unbound;
-- pane.balance below evens splits but is not layout rotation.)

-- Copy mode (tmux copy-mode-vi).
rex.bind("alt+p", "pane.copy_mode.enter") -- tmux M-p.
rex.bind("copy/space", "pane.copy_mode.select", { mode = "char" }) -- tmux Space begin-selection.
rex.bind("copy/ctrl+v", "pane.copy_mode.select", { mode = "block" }) -- tmux v rectangle-toggle (vim blockwise).
rex.bind("copy/q", "pane.copy_mode.exit") -- tmux q cancel.
rex.bind("copy/enter", "pane.copy_mode.yank") -- tmux Enter copy-selection-and-cancel.
-- (tmux F11 second copy-mode key: kept as host.switch below.)
-- No Rex equivalent (left unbound, upstream default): M-m mouse toggle,
-- copy-mode marks (m/M), prompts (p/P), refresh (r), select-to-prompt
-- (M-y/M-Y), Escape clear-selection (exit above is closest).

--------------------------------------------------------------------------------
-- Existing keymap below (unchanged).
--------------------------------------------------------------------------------

-- Sessions.
rex.bind("ctrl+s", "session.switch")
rex.bind(leader("s"), "session.switch")
rex.bind(leader("shift+n"), "session.new")
rex.bind(leader("shift+4"), "session.rename")
rex.bind(leader("n"), "session.next")
rex.bind(leader("p"), "session.previous")
rex.bind(leader("r"), "session.refresh")
rex.bind(leader("shift+d"), "session.close")
rex.bind(leader("shift+u"), "session.undo_close")
rex.bind(leader("e"), "session.expand")
rex.bind(leader("shift+e"), "session.collapse")
rex.bind(leader("shift+c"), "session.collapse_others")
-- session.new.on_host: skipped (use session.new + client.host.switch).
-- session.select: skipped (requires a session_id).

-- Tabs (windows in Rex).
rex.bind(leader("c"), "client.tab.new")
rex.bind(leader(","), "client.tab.rename")
rex.bind(leader("h"), "client.tab.previous")
rex.bind(leader("l"), "client.tab.next")
rex.bind(leader("alt+h"), "client.tab.move.backward")
rex.bind(leader("alt+l"), "client.tab.move.forward")
rex.bind(leader("shift+7"), "client.tab.close")
rex.bind(leader("shift+w"), "client.tab.close_others")
rex.bind(leader("1"), "client.tab.goto", { index = 1 })
rex.bind(leader("2"), "client.tab.goto", { index = 2 })
rex.bind(leader("3"), "client.tab.goto", { index = 3 })
rex.bind(leader("4"), "client.tab.goto", { index = 4 })
rex.bind(leader("5"), "client.tab.goto", { index = 5 })
rex.bind(leader("6"), "client.tab.goto", { index = 6 })
rex.bind(leader("7"), "client.tab.goto", { index = 7 })
rex.bind(leader("8"), "client.tab.goto", { index = 8 })
rex.bind(leader("9"), "client.tab.goto", { index = 9 })
rex.bind(leader("shift+m"), "client.tab.move_to_new_window")
rex.bind(leader("shift+."), "client.tab.move_to_next_session")
rex.bind(leader("shift+,"), "client.tab.move_to_previous_session")
rex.bind(leader("m"), "client.tab.mute")
rex.bind(leader("shift+r"), "client.tab.unread")
-- client.tab.move up/down: skipped (layout-dependent; backward/forward above
-- follow the toolbar layout).

-- Panes: splits.
rex.bind(leader("shift+5"), "pane.split.right")
rex.bind(leader("\\"), "pane.split.right")
rex.bind(leader("-"), "pane.split.down")
rex.bind(leader("shift+'"), "pane.split.down")
rex.bind(leader("shift+\\"), "pane.split.left")
rex.bind(leader("shift+-"), "pane.split.up")
rex.bind(leader("a"), "pane.split.auto")

-- Panes: focus + move.
rex.bind(leader("left"), "pane.focus.left")
rex.bind(leader("right"), "pane.focus.right")
rex.bind(leader("up"), "pane.focus.up")
rex.bind(leader("down"), "pane.focus.down")
rex.bind(leader("shift+left"), "pane.move.left")
rex.bind(leader("shift+right"), "pane.move.right")
rex.bind(leader("shift+up"), "pane.move.up")
rex.bind(leader("shift+down"), "pane.move.down")
rex.bind(leader("o"), "pane.focus_next")
rex.bind(leader("shift+o"), "pane.focus_previous")

-- Panes: close / zoom / balance / resize.
rex.bind(leader("x"), "pane.close")
rex.bind(leader("shift+x"), "pane.close_others")
rex.bind(leader("z"), "pane.zoom")
rex.bind(leader("="), "pane.balance")
-- Resize without a mode: leader+alt+arrows, shift for bigger steps.
rex.bind(leader("alt+left"), "pane.resize", { direction = "left" })
rex.bind(leader("alt+right"), "pane.resize", { direction = "right" })
rex.bind(leader("alt+up"), "pane.resize", { direction = "up" })
rex.bind(leader("alt+down"), "pane.resize", { direction = "down" })
rex.bind(leader("alt+shift+left"), "pane.resize", { direction = "left", amount = 15 })
rex.bind(leader("alt+shift+right"), "pane.resize", { direction = "right", amount = 15 })
rex.bind(leader("alt+shift+up"), "pane.resize", { direction = "up", amount = 15 })
rex.bind(leader("alt+shift+down"), "pane.resize", { direction = "down", amount = 15 })

-- Panes: floating.
rex.bind(leader("f"), "pane.new_floating")
rex.bind(leader("shift+f"), "pane.float")
rex.bind(leader("0"), "pane.minimize_floating")
rex.bind(leader("shift+0"), "pane.minimize_all_floating")

-- Panes: go to / insert / copy / rename.
rex.bind(leader("g"), "pane.go_to")
rex.bind(leader("shift+g"), "pane.go_to_directory")
rex.bind(leader("shift+j"), "pane.move_to_new_tab")
rex.bind(leader("shift+k"), "pane.move_to_tab")
rex.bind("copy/;", "pane.copy_mode.find_again", { direction = "same" })
rex.bind("copy/,", "pane.copy_mode.find_again", { direction = "opposite" })
rex.bind(leader("v"), "pane.view_activity")
rex.bind(leader("i"), "pane.insert_path")
rex.bind(leader("shift+i"), "pane.insert_file")
rex.bind(leader("shift+p"), "pane.insert_photo")
rex.bind(leader("y"), "pane.copy")
rex.bind(leader("shift+y"), "pane.copy_id")
rex.bind(leader("shift+s"), "pane.select_all")
rex.bind(leader("."), "pane.rename")
-- pane.send_key: skipped (per-key escape hatch; e.g. to make cmd+k clear the
-- screen: rex.bind("cmd+k", "pane.send_key", { key = "ctrl+l" })).

-- Keyboard copy mode (Mac preview.32+): cursor through scrollback with vim
-- keys, yank without the mouse. Mirrors tmux copy mode (bare alt+p lives in
-- TMUX PARITY above): universal tmux default is prefix+[ (paste is prefix+]).
-- Inside the mode the client's own keys apply; these rebind them here.
rex.bind(leader("["), "pane.copy_mode.enter")
rex.bind(leader("]"), "pane.paste")
rex.bind("copy/escape", "pane.copy_mode.exit")
rex.bind("copy/h", "pane.copy_mode.move", { to = "left" })
rex.bind("copy/j", "pane.copy_mode.move", { to = "down" })
rex.bind("copy/k", "pane.copy_mode.move", { to = "up" })
rex.bind("copy/l", "pane.copy_mode.move", { to = "right" })
rex.bind("copy/w", "pane.copy_mode.move", { to = "word_forward" })
rex.bind("copy/b", "pane.copy_mode.move", { to = "word_backward" })
rex.bind("copy/e", "pane.copy_mode.move", { to = "word_end" })
rex.bind("copy/0", "pane.copy_mode.move", { to = "line_start" })
rex.bind("copy/shift+4", "pane.copy_mode.move", { to = "line_end" })
rex.bind("copy/g", "pane.copy_mode.move", { to = "history_top" })
rex.bind("copy/shift+g", "pane.copy_mode.move", { to = "history_bottom" })
rex.bind("copy/v", "pane.copy_mode.select", { mode = "char" })
rex.bind("copy/shift+v", "pane.copy_mode.select", { mode = "line" })
rex.bind("copy/y", "pane.copy_mode.yank")
rex.bind("copy/shift+y", "pane.copy_mode.copy_to_line_end")
rex.bind("copy/o", "pane.copy_mode.swap_ends")
rex.bind("copy//", "pane.copy_mode.search", { direction = "forward" })
rex.bind("copy/shift+/", "pane.copy_mode.search", { direction = "backward" })
rex.bind("copy/n", "pane.copy_mode.search_again", { direction = "same" })
rex.bind("copy/shift+n", "pane.copy_mode.search_again", { direction = "opposite" })
rex.bind("copy/f", "pane.copy_mode.find", { direction = "forward" })
rex.bind("copy/shift+f", "pane.copy_mode.find", { direction = "backward" })
rex.bind("copy/t", "pane.copy_mode.find", { direction = "forward", till = true })
rex.bind("copy/shift+t", "pane.copy_mode.find", { direction = "backward", till = true })
-- copy_mode.count: skipped (vim counts start at 1-9 but every digit would
-- need its own binding; type the count is not supported here).

-- Find + scroll + prompts + navigate.
rex.bind("shift+cmd+e", "client.find.open")
rex.bind("cmd+g", "client.find.next")
rex.bind("shift+cmd+g", "client.find.previous")
rex.bind(leader("u"), "client.scroll.page_up")
rex.bind(leader("d"), "client.scroll.page_down")
-- client.scroll.top/bottom: skipped (unbound upstream; use page_up/down or
-- copy mode g/shift+g for history top/bottom instead).
-- client.scroll.lines/pages: skipped (require a count arg; page_up/down above
-- cover paging without args, upstream default).
rex.bind(leader("j"), "client.prompt.next")
rex.bind(leader("k"), "client.prompt.previous")
rex.bind(leader("b"), "client.navigate.back")
rex.bind(leader("shift+b"), "client.navigate.forward")

-- Sidebar.
rex.bind(leader("`"), "client.sidebar.toggle")
rex.bind(leader("shift+`"), "client.sidebar.activity.toggle")
rex.bind(leader("shift+8"), "client.sidebar.activity.by_priority")
rex.bind(leader("shift+9"), "client.sidebar.activity.by_session")
rex.bind(leader("shift+/"), "client.sidebar.filter.focus")
-- client.toolbar.reveal / client.pane_header.reveal: skipped (toolbar is
-- always shown and headers show on hover in settings/, so there is nothing
-- hidden to reveal).

-- Theme / appearance / font.
rex.bind(leader("t"), "client.theme.change")
rex.bind(leader("ctrl+t"), "client.appearance.switch_mode", { mode = "toggle" })
rex.bind("cmd+=", "client.font.increase")
rex.bind("cmd+-", "client.font.decrease")
rex.bind("cmd+0", "client.font.reset")
rex.bind(leader("shift+t"), "client.tab_style.toggle")
-- client.theme.import: skipped (requires a file path).

-- Window.
rex.bind(leader("w"), "client.window.new")
rex.bind(leader("shift+q"), "client.window.close")
rex.bind(leader("shift+enter"), "client.window.fullscreen.toggle")

-- Hosts.
rex.bind("f11", "client.host.switch")
rex.bind(leader("shift+h"), "client.host.add")
rex.bind("f6", "client.host.connect")
rex.bind("f7", "client.host.disconnect")
rex.bind("f8", "client.host.forward_port")
rex.bind("f9", "client.host.remove")

-- Updates.
rex.bind("f1", "client.update.check")
rex.bind("f2", "client.update.status")
rex.bind("f3", "client.update.accept")
rex.bind("f4", "client.update.accept_when_idle")
rex.bind("f5", "client.update.install")
-- client.update.set_automation/set_channel: skipped (one-time setup policy,
-- also in Settings; binding every level/channel would spend five keys).

-- App info / setup chrome.
rex.bind(leader("shift+1"), "client.diagnostics")
rex.bind(leader("shift+2"), "client.debug.copy")
rex.bind(leader("shift+3"), "client.version.copy")
rex.bind(leader("shift+6"), "client.agents.setup")
rex.bind(leader("/"), "client.palette.toggle")
-- client.key_hints.show: skipped (sequence hints show automatically via
-- settings terminal.keyboard.sequence_hints=true; manual show left unbound,
-- upstream default).
rex.bind(leader("shift+l"), "client.quick_look")
rex.bind(leader("'"), "client.close")
rex.bind(leader(";"), "client.notice.dismiss")
rex.bind("f12", "client.visibility.toggle")
rex.bind(leader("ctrl+r"), "client.server.restart")
-- Skipped setup-time chrome (done once in the app UI, not repeat-use):
-- client.config.copy_path, client.config.reload, client.onboarding,
-- client.pair_device, client.permissions, client.shortcuts.edit,
-- client.settings (opens Settings UI).
-- client.mode.enter/exit/exit_all: skipped (key modes were removed).
-- client.key.forward: skipped (scripting aid for rex.send-key flows).
-- client.url.open: skipped (requires a URL).

-- Quick terminal (F10 is the shipped global summon key; this is a leader alias).
rex.bind(leader("q"), "client.quick_terminal.toggle")

-- Applies the settings in settings/ (only bound when APPLY_CLIENT_SETTINGS
-- in init.lua is true; without settings/ the action does not exist).
if APPLY_CLIENT_SETTINGS then
    rex.bind(leader("shift+a"), "apply_settings")
end

-- DISABLED DEFAULTS.
-- Mirrors the live in-app removals in
-- ~/Library/Application Support/com.superlogical.rex/Shortcuts/shortcuts.json
-- (51 pairs; 50 unbound here, 1 skipped below) so a fresh machine matches
-- this Mac: these keys fall through to the terminal. Targeted form
-- (key + action) copies the app exactly; a bind above already wins over a
-- default for the same key, so no unbind is needed where we rebind.
-- Debug: rex config check && rex -C Darkstar keymap.

-- Window / Session (frees cmd+n/w/r/k, shift+cmd+n/w).
rex.unbind("shift+cmd+w", "client.window.close")
rex.unbind("shift+cmd+n", "session.new")
rex.unbind("cmd+r", "session.refresh")
rex.unbind("cmd+n", "client.window.new")
rex.unbind("cmd+n", "session.new")
rex.unbind("shift+cmd+n", "client.window.new")
rex.unbind("cmd+w", "pane.close")
rex.unbind("cmd+w", "client.close")
rex.unbind("cmd+k", "session.switch")
rex.unbind("alt+cmd+n", "session.new.on_host")
rex.unbind("cmd+enter", "pane.split.auto")

-- Tabs (frees cmd+t, ctrl+tab, brackets; alt+cmd+w).
rex.unbind("cmd+t", "client.tab.new")
rex.unbind("alt+cmd+w", "client.tab.close")
rex.unbind("ctrl+tab", "client.tab.next")
rex.unbind("shift+cmd+[BracketRight]", "client.tab.next")
rex.unbind("shift+cmd+]", "client.tab.next")
rex.unbind("ctrl+shift+tab", "client.tab.previous")
rex.unbind("shift+cmd+[BracketLeft]", "client.tab.previous")
rex.unbind("shift+cmd+[", "client.tab.previous")

-- Splits (frees cmd+d, shift+cmd+arrows/d).
rex.unbind("shift+cmd+left", "pane.split.left")
rex.unbind("cmd+d", "pane.split.right")
rex.unbind("shift+cmd+right", "pane.split.right")
rex.unbind("shift+cmd+up", "pane.split.up")
rex.unbind("shift+cmd+d", "pane.split.down")
rex.unbind("shift+cmd+down", "pane.split.down")

-- Focus / Move / Zoom / Float (frees alt+cmd+arrows/enter, alt+shift+cmd+arrows).
-- Note: bare alt+left/right for pane.send_key are freed so the binds above
-- can use those keys for tab.previous/next.
rex.unbind("alt+right", "pane.send_key")
rex.unbind("alt+left", "pane.send_key")
rex.unbind("cmd+]", "pane.focus_next")
rex.unbind("cmd+[", "pane.focus_previous")
rex.unbind("alt+cmd+[", "client.navigate.back")
rex.unbind("alt+cmd+]", "client.navigate.forward")
rex.unbind("alt+cmd+left", "pane.focus.left")
rex.unbind("alt+cmd+right", "pane.focus.right")
rex.unbind("alt+cmd+up", "pane.focus.up")
rex.unbind("alt+cmd+down", "pane.focus.down")
rex.unbind("alt+shift+cmd+left", "pane.move.left")
rex.unbind("alt+shift+cmd+right", "pane.move.right")
rex.unbind("alt+shift+cmd+up", "pane.move.up")
rex.unbind("alt+shift+cmd+down", "pane.move.down")
rex.unbind("shift+cmd+enter", "pane.zoom")
rex.unbind("alt+cmd+enter", "pane.float")

-- Updates (frees shift+cmd+u).
rex.unbind("shift+cmd+u", "client.update.accept")
rex.unbind("alt+shift+cmd+u", "client.update.accept_when_idle")

-- Go to (frees shift+cmd+g for find.previous above).
rex.unbind("shift+cmd+g", "pane.go_to_directory")

-- Sidebar / Toolbar chrome (frees cmd+/, cmd+., alt+cmd+f, shift+cmd+s, etc.).
-- Note: cmd+= for font.increase is NOT unbound here: it is rebound above for
-- the same action (a bind wins over the default, so unbinding first is redundant).
rex.unbind("cmd+/", "client.sidebar.toggle")
rex.unbind("cmd+.", "client.sidebar.activity.toggle")
rex.unbind("alt+cmd+f", "client.sidebar.filter.focus")
rex.unbind("shift+cmd+s", "client.tab_style.toggle")
rex.unbind("alt+cmd+t", "client.toolbar.reveal")
rex.unbind("alt+shift+cmd+t", "client.pane_header.reveal")
