local mod = "ALT"

hl.monitor({ output = "", mode = "preferred", position = "auto-up", scale = 2 })

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")

hl.config({
    input = {
        touchpad = {
            natural_scroll = true,
            clickfinger_behavior = true,
        },
    },
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 4,
    },
    decoration = { rounding = 8 },
    misc = { on_focus_under_fullscreen = 1 },
    animations = { enabled = false },
})

hl.window_rule({ match = { class = "^(com.mitchellh.ghostty)$" }, workspace = "1" })
hl.window_rule({ match = { class = "^(org.pwmt.zathura)$" }, workspace = "2" })
hl.window_rule({ match = { class = "^(firefox)$" }, workspace = "3" })
hl.window_rule({ match = { class = "^(be.alexandervanhee.gradia)$" }, workspace = "4" })
hl.window_rule({ match = { class = "^(org.keepassxc.keepassxc)$" }, workspace = "4" })
hl.window_rule({ match = { class = "^(signal)$" }, workspace = "4" })
hl.window_rule({ match = { title = "^(GAViewer)$" }, workspace = "4" })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" }, workspace = "5" })
hl.window_rule({ match = { class = "^(reaper)$" }, workspace = "5" })
hl.window_rule({ match = { class = "^(org.kde.kdenlive)$" }, workspace = "5" })

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mod .. " + ALT + mouse:272", hl.dsp.window.resize(), { mouse = true })

for workspace, key in ipairs({ "q", "w", "e", "r", "t" }) do
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind(mod .. " + SHIFT + " .. workspace, hl.dsp.window.move({ workspace = workspace, follow = true }))
end

hl.bind(mod .. " + j", hl.dsp.window.cycle_next())
hl.bind(mod .. " + f", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mod .. " + l", hl.dsp.window.resize({ x = 40, y = 0, relative = true }))
hl.bind(mod .. " + h", hl.dsp.window.resize({ x = -40, y = 0, relative = true }))
hl.bind(mod .. " + k", hl.dsp.window.swap({ next = true }))
hl.bind(mod .. " + space", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mod .. " + SHIFT + n", hl.dsp.exec_cmd("flameshot gui"))

-- Package paths are substituted by Home Manager.
hl.bind(mod .. " + SHIFT + v", hl.dsp.exec_cmd("@firefox@"))
hl.bind(mod .. " + SHIFT + k", hl.dsp.exec_cmd("@ghostty@"))
hl.bind(mod .. " + s", hl.dsp.exec_cmd("@gradia@ --screenshot=INTERACTIVE"))

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"))

hl.bind(mod .. " + SHIFT + O", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + d", hl.dsp.layout("dwindle"))
hl.bind(mod .. " + SHIFT + m", hl.dsp.layout("master"))
hl.bind(mod .. " + SHIFT + f", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + l", hl.dsp.exec_cmd("hyprvoice toggle"))
