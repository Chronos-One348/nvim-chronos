local set_hl = vim.api.nvim_set_hl
local colors = require("chronos.colors").current

local M = {}

function M.apply()
  -- Texto y borde SOLO para floats del LSP
  set_hl(0, "LspFloat",       { fg = (colors.lsp.text or "#d0d0d0"), bg = "NONE" })
  set_hl(0, "LspFloatBorder", { fg = colors.lsp.border,              bg = "NONE" })

  -- (Opcional) para :LspInfo
  set_hl(0, "LspInfoBorder",  { fg = colors.lsp.border, bg = "NONE" })

  set_hl(0, "DiagnosticFloatingError", { fg = colors.lsp.error, bg = "NONE" })
  set_hl(0, "DiagnosticFloatingWarn",  { fg = colors.lsp.warn, bg = "NONE" })
  set_hl(0, "DiagnosticFloatingInfo",  { fg = colors.lsp.info, bg = "NONE" })
  set_hl(0, "DiagnosticFloatingHint",  { fg = colors.lsp.hint, bg = "NONE" })
end

return M
