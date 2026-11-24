local fn = require("utils.functions")

hl.on("hyprland.start", function()
    -- Keyring
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Auto delete trash 30 days old
    hl.exec_cmd("trash-empty 30")

    -- Cursors
    hl.exec_cmd("hyprctl setcursor breeze_cursors 24")

    -- Night light (manual coordinates: Madrid)
    hl.exec_cmd("gammastep -l 40.4168:-3.7038")

    -- Forward bluetooth media commands to MPRIS
    hl.exec_cmd("mpris-proxy")

    -- Ensure the shell has an initial colour scheme
    hl.exec_cmd("test -f \"$HOME/.local/state/caelestia/scheme.json\" || caelestia scheme set -n caelestia")

    -- Start shell
    hl.exec_cmd("caelestia shell -d")
end)

-- Resizer listeners
local function apply_resizer_rules(win)
    local float_center = {
        hl.dsp.window.float({ action = "on", window = win }),
        hl.dsp.window.center({ window = win }),
    }
    local pip_actions = fn.move_actions(win) or {}

    -- Bitwarden
    fn.resizer(win, "Bitwarden", 20, 54, float_center, true, "class")                                       -- Native app
    fn.resizer(win, "^Extension: %(Bitwarden Password Manager%) %- Bitwarden", 20, 54, float_center, false) -- Firefox
    fn.resizer(win, "nngceckbapebfimnlniiiahkandclblb", 20, 54, float_center, true, "class")                -- Chromium/Brave

    -- Picture in picture
    fn.resizer(win, "^Picture[- ]in[- ][Pp]icture$", 0, 0, pip_actions, false)
end

hl.on("window.title", apply_resizer_rules)
hl.on("window.open", apply_resizer_rules)
