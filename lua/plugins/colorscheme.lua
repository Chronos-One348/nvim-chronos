return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("onedarkpro").setup({
        options = {
          transparency = true,
        },
        styles = {
          comments  = "NONE",
          keywords  = "NONE",
          functions = "NONE",
          variables = "NONE",
        },
      })
    end,
  },

 {
    "loctvl842/monokai-pro.nvim",
    priority = 950,   -- debajo de onedark, encima de otros themes
    lazy = false,
    config = function()
      require("monokai-pro").setup({
        transparent_background = true,  -- ⬅️ transparencia global
        override = function()
          return {
            StatusLine   = { bg = "NONE", ctermbg = "NONE" },
            StatusLineNC = { bg = "NONE", ctermbg = "NONE" },
            -- opcional: si el tema colorea también la tabline
            TabLine      = { bg = "NONE" },
            TabLineFill  = { bg = "NONE" },
            TabLineSel   = { bg = "NONE" },
          }
        end,
        terminal_colors = true,
        devicons = true,
        filter = "pro",                 -- otras: "classic","octagon","machine","ristretto","spectrum"
        styles = {
          comment      = { italic = false },
          keyword      = { italic = false },
          type         = { italic = false },
          storageclass = { italic = false },
          structure    = { italic = false },
          parameter    = { italic = false },
          annotation   = { italic = false },
          tag_attribute= { italic = false },
        },
        -- limpia fondo en UIs típicas para que la transparencia sea consistente
        background_clear = {
          "float_win",
          "telescope",
          "which-key",
          "renamer",
          "notify",
          -- "neo-tree", "nvim-tree", "bufferline",  -- descomenta si también quieres esos transparentes
        },
        plugins = {
          indent_blankline = { context_highlight = "default", context_start_underline = false },
        },
      })
      -- TIP: para probar al vuelo => :colorscheme monokai-pro
    end,
  },
}
