return {
  "NvChad/nvim-colorizer.lua",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    filetypes = { "*" },
    user_default_options = {
      mode = "background", -- o "foreground" si usas transparencia y no se ve
      RRGGBB   = true,
      RGB      = true,
      RRGGBBAA = true,
      AARRGGBB = true,
      names    = false,
      css      = false,
      css_fn   = false,
      -- tailwind  = "both", -- si te interesa
    },
  },
  config = function(_, opts)
    local ok, colorizer = pcall(require, "colorizer")
    if not ok then return end
    colorizer.setup(opts)

    -- Asegura que el buffer actual quede atachado al cargar
    vim.defer_fn(function()
      pcall(colorizer.attach_to_buffer)
    end, 0)

    -- Reatachar cuando editas o entras al buffer
    local grp = vim.api.nvim_create_augroup("ChronosColorizer", { clear = true })
    vim.api.nvim_create_autocmd(
      { "BufWinEnter", "BufEnter", "TextChanged", "TextChangedI", "InsertLeave" },
      {
        group = grp,
        callback = function()
          pcall(colorizer.attach_to_buffer)
        end,
      }
    )

    -- Al cambiar de tema (Themery/ColorScheme), recargar todos los buffers
    vim.api.nvim_create_autocmd({ "ColorScheme", "User" }, {
      group = grp,
      pattern = { "ThemeryLoad" },
      callback = function()
        pcall(vim.cmd, "ColorizerReloadAllBuffers")
      end,
    })
  end,
}
