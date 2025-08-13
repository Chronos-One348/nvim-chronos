return {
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

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,            -- por encima de monokai-pro (950)
    lazy = false,               -- disponible desde el arranque
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",       -- latte (claro), frappe, macchiato, mocha (oscuro)
        background = { light = "latte", dark = "mocha" },
        transparent_background = true,
        term_colors = true,
        float = { transparent = true, solid = false },
        no_italic = true,
        no_bold = false,
        styles = {
          comments = {}, keywords = {}, types = {}, functions = {}, variables = {},
        },
        default_integrations = true,
        auto_integrations = false,
        integrations = {
          telescope = { enabled = true },
          treesitter = true,
          gitsigns   = true,
          native_lsp = {
            enabled = true,
            virtual_text = {
              errors = {}, warnings = {}, hints = {}, information = {}, ok = {},
            },
            underlines = {
              errors = { "underline" },
              warnings = { "underline" },
              hints = { "underline" },
              information = { "underline" },
              ok = { "underline" },
            },
            inlay_hints = { background = false },
          },
          -- evita “word glow” de illuminate
          illuminate = { enabled = false },
          snacks = { enabled = false }, -- si lo prefieres apagado desde el theme
        },
        -- Transparente en barras/pestañas para que no “aparezca negro”
        custom_highlights = function(c)
          return {
            StatusLine   = { bg = c.none },
            StatusLineNC = { bg = c.none },
            TabLine      = { bg = c.none },
            TabLineFill  = { bg = c.none },
            TabLineSel   = { bg = c.none },
            -- floats
            NormalFloat  = { bg = c.none },
            FloatBorder  = { fg = c.overlay1, bg = c.none },
          }
        end,
      })
      -- TIP: para probar al vuelo => :colorscheme catppuccin
      -- (No lo llamo aquí para no pisarte el theme actual)
    end,
  },
}
