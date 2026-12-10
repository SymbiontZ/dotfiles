hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-- Hold F9: grabar; Release: transcribe and executes a command
hl.bind("F9", hl.dsp.exec_cmd("hex dictation start"))
hl.bind("F9", hl.dsp.exec_cmd("voicecmd"), { release = true })

-- Same as the upper one, but for mouse lateral button
hl.bind("mouse:275", hl.dsp.exec_cmd("hex dictation start"))
hl.bind("mouse:275", hl.dsp.exec_cmd("voicecmd"), { release = true })

-- Paste last transcribed from hex
hl.bind("F10", hl.dsp.exec_cmd("hex paste-last"))
