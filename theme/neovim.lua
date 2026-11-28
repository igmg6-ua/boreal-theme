return {
  { "omacom/aether.nvim", branch = "v3", name = "aether", priority = 1000,
    opts = { transparent = false, dim_inactive = false, colors = {
      bg = "#263849",
      bg_dark = "#2B4254",
      bg_dark1 = "#2D4556",
      bg_highlight = "#344F60",
      fg = "#E2EEE9",
      fg_dark = "#B6C9D0",
      fg_gutter = "#A5BBC5",
      comment = "#9EB2C2",
      dark3 = "#A5BBC5",
      dark5 = "#B6C9D0",
      terminal_black = "#263849",
      blue = "#68DFF0",
      blue0 = "#426878",
      blue1 = "#68DFF0",
      blue2 = "#97C8FA",
      blue5 = "#87D9DD",
      blue6 = "#ADF0E9",
      blue7 = "#344F60",
      cyan = "#87D9DD",
      teal = "#79E3B6",
      green = "#B9E879",
      green1 = "#B9E879",
      green2 = "#91DEB6",
      purple = "#CAA5FF",
      magenta = "#FFA4C9",
      magenta2 = "#C4B2EB",
      orange = "#FFA4C9",
      yellow = "#F3D58C",
      red = "#F2A0A4",
      red1 = "#F2A0A4",
      special_char = "#87D9DD",
      accent = "#79E3B6",
      background = "#263849",
      foreground = "#E2EEE9",
      selection = "#426878",
      selection_background = "#426878",
      selection_foreground = "#F0F7F2",
    },
    styles = { comments = { italic = true }, keywords = { bold = true },
      functions = {}, variables = {}, sidebars = "dark", floats = "dark" },
    on_highlights = function(h, c)
      h.Comment = { fg = "#9EB2C2", italic = true }
      h["@comment"] = { fg = "#9EB2C2", italic = true }
      -- Reading/search surfaces use the aurora palette; warning text may stay warm.
      h.IncSearch = { bg = "#79E3B6", fg = "#263849", bold = true }
      h.Todo = { bg = "#344F60", fg = "#79E3B6", bold = true }
      h.DapStoppedLine = { bg = "#304E51" }
      h.MiniSurround = { bg = "#426878", fg = "#F0F7F2" }
      h.FlashCurrent = { bg = "#79E3B6", fg = "#263849", bold = true }
      h.NormalFloat = { bg = "#2D4556", fg = "#E2EEE9" }
      h.Pmenu = { bg = "#2D4556", fg = "#E2EEE9" }
      h.PmenuSel = { bg = "#426878", fg = "#F0F7F2" }
      h.FloatBorder = { bg = "#2D4556", fg = "#87D9DD" }
      h["@variable"] = { fg = "#E2EEE9" }
      h["@variable.parameter"] = { fg = "#BED6EE" }
      h["@variable.member"] = { fg = "#97C8FA" }
      h["@function"] = { fg = "#68DFF0" }
      h["@keyword"] = { fg = "#CAA5FF", bold = true }
      h["@string"] = { fg = "#B9E879" }
      h["@number"] = { fg = "#FFA4C9" }
      h["@type"] = { fg = "#F3D58C", bold = true }
    end,
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "aether" } },
  { "nvim-lualine/lualine.nvim", opts = function(_, opts)
      opts.options = opts.options or {}
      local base = { b = { fg = "#B6C9D0", bg = "None" }, c = { fg = "#E2EEE9", bg = "None" } }
      local palette = {}
      for mode, color in pairs({ normal = "#79E3B6", insert = "#87D9DD", visual = "#C4B2EB",
          replace = "#F2A0A4", command = "#99C9EB", inactive = "#A5BBC5" }) do
        palette[mode] = vim.deepcopy(base)
        palette[mode].a = { fg = "#263849", bg = color, gui = "bold" }
      end
      opts.options.theme = palette
    end,
  },
}
