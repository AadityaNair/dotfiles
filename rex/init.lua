-- TODO: Copy just the prompt
-- TODO: Move to copy mode
-- TODO: Enable NVIM Copying
-- TODO: Show time somehow

-- TODO: Configure everything via files only
-- TODO: Setup Keybindings via files only
-- TODO: Get parity with TMUX

APPLY_CLIENT_SETTINGS = true

if APPLY_CLIENT_SETTINGS then
    require("settings")
end
require("keybindings")
