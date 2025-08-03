local set_hl = vim.api.nvim_set_hl
local colors = require("chronos.colors").current

local M = {}

function M.apply()
  set_hl(0, "TelescopeBorder", { fg =        colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopePromptBorder", { fg =  colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopeResultsBorder", { fg = colors.telescope.border, bg = "none" })
  set_hl(0, "TelescopePreviewBorder", { fg = colors.telescope.border, bg = "none" })

  set_hl(0, "TelescopeSelection", { bg =      colors.base })
  set_hl(0, "TelescopeSelectionCaret", { fg = colors.base })


  set_hl(0, "TelescopeMatching", { fg = "#fab387", bold = true })
end

return M
