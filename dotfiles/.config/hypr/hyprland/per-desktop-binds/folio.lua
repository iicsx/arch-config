hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("qs ipc -c folio call shell brightnessUp"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("qs ipc -c folio call shell brightnessDown 5%"), { locked = true })

hl.bind("CTRL+ALT + Delete", hl.dsp.exec_cmd("qs ipc -c folio call shell session"))
-- hl.bind("CTRL + Escape", hl.dsp.exec_cmd("noctalia msg notification-clear-active"))

hl.bind("SUPER + R", hl.dsp.exec_cmd("qs ipc -c folio call shell launcher"))

-- hl.bind("SUPER + W", hl.dsp.exec_cmd("noctalia msg panel-open wallpaper"))

--#! Session
hl.bind("SUPER + L", hl.dsp.exec_cmd("qs ipc -c folio call shell lock"))
