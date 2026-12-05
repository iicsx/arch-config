hl.curve("quart", { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
hl.curve("expo", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.animation({ leaf = "windowsIn", enabled = false, speed = 6, bezier = "quart", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = false, speed = 5, bezier = "quart", style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = false, speed = 6, bezier = "quart", style = "slide" })
hl.animation({ leaf = "fade", enabled = false, speed = 6, bezier = "quart" })
hl.animation({ leaf = "workspaces", enabled = false, speed = 6, bezier = "expo", style = "slidefade 20%" })

hl.animation({ leaf = "monitorAdded", enabled = false })
