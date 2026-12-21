local palette = require("nott.palette")

-- The variant of the loaded colour scheme; `nott` follows the background.
local loaded = { ["nott-night"] = "nott", ["nott-twilight"] = "rokkr", ["nott-day"] = "dagr" }
local variant = loaded[vim.g.colors_name] or (vim.o.background == "light" and "dagr" or "nott")
local c = palette.get(variant)

return {
  normal = {
    a = { bg = c.blue, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  insert = {
    a = { bg = c.emerald, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  visual = {
    a = { bg = c.violet, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  replace = {
    a = { bg = c.red, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  command = {
    a = { bg = c.yellow, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  terminal = {
    a = { bg = c.cyan, fg = c.base, gui = "bold" },
    b = { bg = c.raised, fg = c.fg },
    c = { bg = c.night, fg = c.fg2 },
  },
  inactive = {
    a = { bg = c.night, fg = c.muted },
    b = { bg = c.night, fg = c.muted },
    c = { bg = c.night, fg = c.muted },
  },
}
