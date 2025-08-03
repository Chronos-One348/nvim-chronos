-- ~/.config/nvim/lua/chronos/highlights/general.lua
local set_hl = vim.api.nvim_set_hl
local C = require("chronos.colors")

local M = {}

function M.apply()
  local colors = C.get()  -- <- runtime, no arriba

  -- TUS grupos built-in (los de siempre)
  set_hl(0, "CursorLine",    { bg = colors.base, blend = 0 })
  set_hl(0, "CursorLineNr",  { bg = colors.base, fg = "#ffffff", bold = true })
  set_hl(0, "YankHighlight", { fg = colors.base, bg = colors.base })
  set_hl(0, "Visual",        { bg = colors.visual })
  set_hl(0, "ColorColumn",   { bg = colors.base })
  set_hl(0, "FloatBorder",   { fg = colors.base })

  -- GRUPOS PROPIOS (mismos colores) para asignar por ventana
  set_hl(0, "ChronosCursorLine",   { bg = colors.base,   blend = 0 })
  set_hl(0, "ChronosCursorLineNr", { bg = colors.base,   fg = "#ffffff", bold = true })
  set_hl(0, "ChronosYankHL",       { fg = colors.base,   bg = colors.base })
  set_hl(0, "ChronosVisual",       { bg = colors.visual })
  set_hl(0, "ChronosColorColumn",  { bg = colors.base })
  set_hl(0, "ChronosFloatBorder",  { fg = colors.base })
end

return M
