--[[
===============================================================================
ÍNDICE DE COLORSCHEMES (oscuro + fondo transparente)
-------------------------------------------------------------------------------
1) TokyoNight Night (folke/tokyonight.nvim)  ← NUEVO
===============================================================================
]]

return {
  -----------------------------------------------------------------------------
  -- 1) TokyoNight (Night) — MÁS OSCURO + TRANSPARENTE ← NUEVO
  -----------------------------------------------------------------------------
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("tokyonight").setup({
        style = "night",              -- variante más oscura
        transparent = true,           -- fondo transparente
        terminal_colors = true,
        styles = {
          comments  = { italic = false },
          keywords  = { italic = false },
          functions = {},
          variables = {},
        },
        on_highlights = function(hl, c)
          hl.StatusLine   = { bg = "NONE", fg = c.blue }
          hl.StatusLineNC = { bg = "NONE", fg = c.gray }
          hl.TabLine      = { bg = "NONE", fg = c.comment }
          hl.TabLineFill  = { bg = "NONE" }
          hl.TabLineSel   = { bg = "NONE", fg = c.blue, bold = true }
          hl.NormalFloat  = { bg = "NONE" }
          hl.FloatBorder  = { fg = c.border_highlight, bg = "NONE" }
        end,
      })
    end,
  },
}
