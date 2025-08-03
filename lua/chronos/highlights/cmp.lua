local set_hl = vim.api.nvim_set_hl
local colors = require("chronos.colors").current

local M = {}

function M.apply()
  ---------------------------------------------------------------------------
  -- Menú de sugerencias (ventana principal)
  ---------------------------------------------------------------------------

  -- CAMBIO: usar namespace 0 (global). Antes tenías `set_hl(1, ...)`
  set_hl(0, "CmpBorder", { fg = colors.cmp.border, bg = "NONE" })

  -- CAMBIO: el texto del menú principal. Antes usabas `fg = colors.cmp.border`
  set_hl(0, "Pmenu",    { bg = "NONE", fg = (colors.cmp.text or "#dddddd") })
  set_hl(0, "PmenuSel", { bg = colors.visual, fg = (colors.cmp.text or "#dddddd"), bold = true })

  -- NUEVO: scrollbar del menú (opcional)
  set_hl(0, "PmenuSbar",  { bg = "NONE" })
  set_hl(0, "PmenuThumb", { bg = colors.cmp.border })

  -- NUEVO: columnas internas que pinta nvim-cmp
  set_hl(0, "CmpItemAbbr",      { fg = (colors.cmp.text or "#dddddd"), bg = "NONE" }) -- texto principal
  set_hl(0, "CmpItemAbbrMatch", { fg = (colors.cmp.subText or "#ffffff"), bold = true }) -- parte matcheada
  set_hl(0, "CmpItemMenu",      { fg = colors.cmp.border, bg = "NONE", italic = true }) -- etiqueta de la fuente
  set_hl(0, "CmpItemKind",      { fg = colors.cmp.border, bg = "NONE" }) -- icono/tipo (Function, Variable, etc.)

  ---------------------------------------------------------------------------
  -- Popup de documentación (sigue igual, solo aseguramos namespace 0)
  ---------------------------------------------------------------------------
  set_hl(0, "CmpDocumentation",       { fg = (colors.cmp.text or "#dddddd"), bg = "NONE" })
  set_hl(0, "CmpDocumentationBorder", { fg = colors.cmp.subBorder,           bg = "NONE" })

  -- Compat con nombres antiguos por si algo los usa
  set_hl(0, "CmpDoc",       { link = "CmpDocumentation" })
  set_hl(0, "CmpDocBorder", { link = "CmpDocumentationBorder" })
end

return M
