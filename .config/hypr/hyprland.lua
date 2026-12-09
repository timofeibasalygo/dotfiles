------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1.0",
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "rofi -show run"
local browser     = "firefox"
local notes       = "obsidian"
local editor      = "code"
local editorAlt   = "subl"
local colorPicker = "hyprpicker"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP")

    -- Core services
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1") -- Polkit to manage passwords
    hl.exec_cmd("/usr/bin/dunst")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww init && awww img ~/.dotfiles/.config/assets/backgrounds/kita_ikuyo_gray.png")
    hl.exec_cmd("wl-paste --type text --watch cliphist store") -- clipboard
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("waybar")
end)


------------------------------
---- ENVIRONMENT VARIABLES ----
------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

-- X-Cursor
hl.env("XCURSOR_THEME", "BreezeX-RoséPine")
hl.env("XCURSOR_SIZE", "24")

-- Hypr-Cursor
hl.env("HYPRCURSOR_THEME", "rose-pine-hyprcursor")
hl.env("HYPRCURSOR_SIZE", "24")

-- Toolkit Backend Variables
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- XDG Specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 5,

        border_size = 2,

        col = {
            -- col.active_border = rgb(c5cee0)
            active_border = "rgb(c5cee0)",
            -- col.inactive_border = rgb(24273A) rgb(24273A) rgb(24273A) rgb(27273A) 45deg
            inactive_border = {
                colors = { "rgb(24273A)", "rgb(24273A)", "rgb(24273A)", "rgb(27273A)" },
                angle  = 45,
            },
        },

        -- Set to true enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding = 10,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled           = true,
            size              = 3,
            passes            = 3,
            new_optimizations = true,
            vibrancy          = 0.1696,
            ignore_opacity    = true,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper  = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo    = true, -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,
        vrr                      = 0,
    },
})


------------------------
---- ANIMATIONS ----
------------------------

-- Default animations, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("wind",   { type = "bezier", points = { {0.05, 0.9},  {0.1, 1.05} } })
hl.curve("winIn",  { type = "bezier", points = { {0.1, 1.1},   {0.1, 1.1}  } })
hl.curve("winOut", { type = "bezier", points = { {0.3, -0.3},  {0, 1}      } })
hl.curve("liner",  { type = "bezier", points = { {1, 1},       {1, 1}      } })

hl.animation({ leaf = "windows",     enabled = true, speed = 6, bezier = "wind",   style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 6, bezier = "winIn",  style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 5, bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind",   style = "slide" })
hl.animation({ leaf = "fade",       enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5,  bezier = "wind" })


---------------
---- INPUT ----
---------------

-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    input = {
        kb_layout  = "us,ru",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:win_space_toggle, fkeys:basic_13-24",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },

    gestures = {
        workspace_swipe_touch = true,
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


----------------------
---- KEYBINDINGS ----
----------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(mainMod .. " + T",  hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B",  hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + O",  hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + C",  hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + S",  hl.dsp.exec_cmd(editorAlt))
hl.bind(mainMod .. " + Q",  hl.dsp.window.close())
hl.bind(mainMod .. " + M",  hl.dsp.exit())
hl.bind(mainMod .. " + F",  hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + W",  hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + K",  hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + J",  hl.dsp.layout("togglesplit"))

-- Enable/disable hyprland animations
hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd("~/.config/hypr/gamemode.sh"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Move/resize windows + Mouse
hl.bind(mainMod .. " + Z", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + X", hl.dsp.window.resize(), { mouse = true })

-- Resize windows
hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.resize({ x = 30,  y = 0,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Left",  hl.dsp.window.resize({ x = -30, y = 0,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Up",    hl.dsp.window.resize({ x = 0,   y = -30, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + Down",  hl.dsp.window.resize({ x = 0,   y = 30,  relative = true }), { repeating = true })

-- Colour Picker
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(colorPicker .. " | wl-copy"))

-- Change wallpaper
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(
    "awww img ~/.dotfiles/.config/assets/backgrounds/kita_ikuyo_gray.png --transition-fps 255 --transition-type outer --transition-duration 0.8"))
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(
    "awww img ~/.dotfiles/.config/assets/backgrounds/kita_ikuyo.png --transition-fps 255 --transition-type outer --transition-duration 0.8"))

-- Screen locking
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- wlogout
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd("wlogout"))

-- waybar
hl.bind("CTRL + Escape", hl.dsp.exec_cmd("killall waybar || waybar")) -- toggle waybar

-- Screenshot
-- add --cursor flag to include cursor also, --freeze flag to freeze before selection
hl.bind("Print",               hl.dsp.exec_cmd("grimblast --notify copysave screen")) -- Entire screen + clipboard copy
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("grimblast --notify copysave active")) -- current Active window only + clipboard copy
hl.bind(mainMod .. " + ALT + Print", hl.dsp.exec_cmd("grimblast --notify copysave area")) -- Select area to take screenshot

-- Volume and Media Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"))
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("pamixer -t"))
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause",       hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl previous"))

-- Screen brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))


-------------------------------
---- WINDOWS AND WORKSPACES ----
-------------------------------

-- Use hyprctl clients to look for window class

-- See https://wiki.hypr.land/configuring/core/rules/
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/

-- Example window rules
-- hl.window_rule({ match = { class = "^(kitty)$" }, float = true })
-- hl.window_rule({ match = { class = "^(jome)$" }, float = true })

-- Hyprland reports tiled windows as "maximized" to clients (so they don't draw
-- client-side decorations). Some apps (kitty, Electron apps, ...) remember that
-- and ask to be maximized again on their next launch, which makes new windows
-- cover the whole screen instead of tiling. Ignore those maximize requests.
hl.window_rule({
    name           = "suppress-maximize",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Layer rules
hl.layer_rule({
    name  = "blur-tofi",
    match = { namespace = "tofi" },
    blur  = true,
})

hl.layer_rule({
    name  = "blur-dunst",
    match = { namespace = "dunst" },
    blur  = true,
})
