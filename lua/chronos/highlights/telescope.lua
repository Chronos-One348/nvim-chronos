local set_hl = vim.api.nvim_set_hl
local colors = require("chronos.colors").current

local M = {}

-- pequeño helper para elegir el primer color disponible
local function pick(...)
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if v and v ~= "" then return v end
  end
end

-- Paleta Kanagawa Dragon (aproximada)
local k = {
  text       = colors.telescope.text,
  accent     = colors.telescope.accent,
  accent2    = colors.telescope.accent2,
  title      = colors.telescope.title,
}

function M.apply()
  ---------------------------------------------------------------------------
  -- Bordes (NO CAMBIAR) -> siguen usando tu colors.telescope.border
  ---------------------------------------------------------------------------
  set_hl(0, "TelescopeBorder",        { fg = colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopePromptBorder",  { fg = colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopeResultsBorder", { fg = colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopePreviewBorder", { fg = colors.telescope.border, bg = "none" })

  ---------------------------------------------------------------------------
  -- Texto base (fg) en cada panel: tonos Old White (Kanagawa Dragon)
  ---------------------------------------------------------------------------
  set_hl(0, "TelescopeNormal",        { fg = pick(colors.telescope.text,        k.text), bg = "none" })
  set_hl(0, "TelescopePromptNormal",  { fg = pick(colors.telescope.prompt_text,  k.text), bg = "none" })
  set_hl(0, "TelescopeResultsNormal", { fg = pick(colors.telescope.results_text, k.text), bg = "none" })
  set_hl(0, "TelescopePreviewNormal", { fg = pick(colors.telescope.preview_text, k.text), bg = "none" })

  ---------------------------------------------------------------------------
  -- Selección: mantenemos tu bg (oscuro) y mejoramos legibilidad del fg
  ---------------------------------------------------------------------------
  set_hl(0, "TelescopeSelection",      { fg = pick(colors.telescope.selection_fg, k.text), bg = colors.base })
  -- Si prefieres que el caret destaque con acento Kanagawa, descomenta la línea de abajo y comenta la actual:
  -- set_hl(0, "TelescopeSelectionCaret", { fg = k.accent })
  set_hl(0, "TelescopeSelectionCaret", { fg = colors.base })

  ---------------------------------------------------------------------------
  -- Prefijo del prompt + títulos (acento azul/violeta típico de Kanagawa)
  ---------------------------------------------------------------------------
  set_hl(0, "TelescopePromptPrefix", { fg = pick(colors.telescope.accent, k.accent), bg = "none" })

  set_hl(0, "TelescopeTitle",        { fg = pick(colors.telescope.title, k.title), bold = true, bg = "none" })
  set_hl(0, "TelescopePromptTitle",  { fg = pick(colors.telescope.title, k.title), bold = true, bg = "none" })
  set_hl(0, "TelescopeResultsTitle", { fg = pick(colors.telescope.title, k.title), bold = true, bg = "none" })
  set_hl(0, "TelescopePreviewTitle", { fg = pick(colors.telescope.title, k.title), bold = true, bg = "none" })

  ---------------------------------------------------------------------------
  -- Palabras que hacen match: Carp Yellow (calor suave de Dragon)
  ---------------------------------------------------------------------------
  set_hl(0, "TelescopeMatching", { fg = k.accent2, bold = true })
end

return M
