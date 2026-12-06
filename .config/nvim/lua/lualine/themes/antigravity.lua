-- Lualine theme matching Antigravity ("Onyx") Dark & Light palettes.
local is_dark = vim.o.background ~= "light"

local c = is_dark and {
  bg      = "#111114",
  bg_alt  = "#1A1B20",
  fg      = "#BCBDC6",
  fg_dim  = "#636470",
  fg_bold = "#FFFFFF",
  blue    = "#2F71E3",
  green   = "#7AAE66",
  purple  = "#AE81FF",
  yellow  = "#E6DB74",
  red     = "#DE5555",
} or {
  bg      = "#F3F3F5",
  bg_alt  = "#E6E7EB",
  fg      = "#3F3F46",
  fg_dim  = "#8E8E95",
  fg_bold = "#FFFFFF",
  blue    = "#2F75C3",
  green   = "#58983F",
  purple  = "#7E22CE",
  yellow  = "#AC830B",
  red     = "#CB3D3D",
}

return {
  normal = {
    a = { fg = c.fg_bold, bg = c.blue, bold = true },
    b = { fg = c.fg, bg = c.bg_alt },
    c = { fg = c.fg, bg = c.bg },
  },
  insert = {
    a = { fg = c.fg_bold, bg = c.green, bold = true },
    b = { fg = c.fg, bg = c.bg_alt },
  },
  visual = {
    a = { fg = c.fg_bold, bg = c.purple, bold = true },
    b = { fg = c.fg, bg = c.bg_alt },
  },
  replace = {
    a = { fg = c.fg_bold, bg = c.red, bold = true },
    b = { fg = c.fg, bg = c.bg_alt },
  },
  command = {
    a = { fg = is_dark and "#070708" or "#FFFFFF", bg = c.yellow, bold = true },
    b = { fg = c.fg, bg = c.bg_alt },
  },
  inactive = {
    a = { fg = c.fg_dim, bg = c.bg },
    b = { fg = c.fg_dim, bg = c.bg },
    c = { fg = c.fg_dim, bg = c.bg },
  },
}
