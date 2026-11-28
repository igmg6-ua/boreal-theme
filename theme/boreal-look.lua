-- Boreal: short, calm motion and soft architectural edges.
local aurora = { colors = { "rgba(79E3B6dd)", "rgba(87D9DDcc)", "rgba(C4B2EBaa)" }, angle = 35 }
hl.config({
  general = { gaps_in = 7, gaps_out = 14, border_size = 2,
    col = { active_border = aurora, inactive_border = "rgba(718B9B66)" } },
  decoration = { rounding = 18, rounding_power = 2,
    active_opacity = 1.0, inactive_opacity = 1.0,
    dim_inactive = false,
    shadow = { enabled = true, range = 16, render_power = 3, color = "rgba(14243244)" },
    blur = { enabled = false } },
  group = { col = { border_active = aurora, border_inactive = "rgba(718B9B66)" } },
})
hl.animation({ leaf = "windowsIn", enabled = true, speed = 2.0, bezier = "easeOutQuint", style = "popin 98%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.3, bezier = "easeOutQuint", style = "popin 98%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 2.6, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1.8, bezier = "easeOutQuint" })
