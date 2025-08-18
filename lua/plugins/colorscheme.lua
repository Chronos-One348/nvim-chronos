return {
 {
    "loctvl842/monokai-pro.nvim",
    priority = 950,
    lazy = false,
    config = function()
      require("monokai-pro").setup({
        transparent_background = true,
        override = function()
          return {
            StatusLine   = { bg = "NONE", ctermbg = "NONE" },
            StatusLineNC = { bg = "NONE", ctermbg = "NONE" },
            TabLine      = { bg = "NONE" },
            TabLineFill  = { bg = "NONE" },
            TabLineSel   = { bg = "NONE" },
          }
        end,
        terminal_colors = true,
        devicons = true,
        filter = "pro",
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
        background_clear = {
          "float_win",
          "telescope",
          "which-key",
          "renamer",
          "notify",
        },
        plugins = {
          indent_blankline = { context_highlight = "default", context_start_underline = false },
        },
      })
    end,
  },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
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
          illuminate = { enabled = false },
          snacks = { enabled = false },
        },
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
    end,
  },

  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("gruvbox").setup({
        terminal_colors = true,
        contrast = "hard",         -- "hard" | "soft" | ""
        transparent_mode = true,   -- 👈 fondo transparente
        italic = {
          strings = false,
          emphasis = false,
          comments = true,
          operators = false,
          folds = true,
        },
        overrides = {
          Normal       = { bg = "none" },
          NormalFloat  = { bg = "none" },
          SignColumn   = { bg = "none" },
          LineNr       = { bg = "none" },
          EndOfBuffer  = { bg = "none" },
        },
      })
      -- :colorscheme gruvbox lo cargas desde Themery
    end,
  },
}
