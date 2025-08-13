return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  opts = function()
    local C = require("chronos.colors").get()
    local hooks = require("ibl.hooks")

    -- ⬇️ CAMBIA AQUÍ los colores:
    --    • subtle        → color de las guías de indent (ventana activa)
    --    • subtle_unf    → guías cuando la ventana NO está activa (opcional)
    --    • scope_accent  → color del scope (nivel actual)
    local subtle       = "#3b4252"  -- ← tu color fijo para las guías (ej. gris sobrio)
    local subtle_unf   = "#2f3542"  -- ← más tenue para ventanas inactivas (opcional)
    local scope_accent = "#131212"  -- ← acento del scope

    -- (Si quieres mantenerlo dinámico por tema, usa esta variante en vez de lo de arriba:)
    -- local subtle       = (C.indent and C.indent.fg) or (C.base or "#2e313d")
    -- local subtle_unf   = (C.indent and C.indent.unfocused) or "#2a2d37"
    -- local scope_accent = (C.lsp and C.lsp.border) or (C.lazy and C.lazy.title) or "#5fa9a7"

    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      vim.api.nvim_set_hl(0, "ChronosIndentGuide", { fg = subtle,      nocombine = true })
      vim.api.nvim_set_hl(0, "ChronosIndentScope", { fg = scope_accent, nocombine = true, bold = true })
      vim.api.nvim_set_hl(0, "ChronosIndentGuideUnfocused", { fg = subtle_unf, nocombine = true })
    end)

    local aug = vim.api.nvim_create_augroup("chronos_ibl_focus", { clear = true })
    vim.api.nvim_create_autocmd({ "WinEnter" }, {
      group = aug,
      callback = function()
        vim.api.nvim_set_hl(0, "ChronosIndentGuide", { link = "ChronosIndentGuide" })
      end,
    })
    vim.api.nvim_create_autocmd({ "WinLeave" }, {
      group = aug,
      callback = function()
        vim.api.nvim_set_hl(0, "ChronosIndentGuide", { link = "ChronosIndentGuideUnfocused" })
      end,
    })

    return {
      indent = {
        char = "▏",
        tab_char = "▏",
        highlight = { "ChronosIndentGuide" },
        smart_indent_cap = true,
      },
      scope = {
        enabled = true,
        show_start = true,
        show_end = true,
        highlight = { "ChronosIndentScope" },
      },
      whitespace = { remove_blankline_trail = true },
      exclude = {
        filetypes = {
          "help","alpha","dashboard","lazy","mason","TelescopePrompt","NvimTree","neo-tree",
          "undotree","gitcommit","markdown","toggleterm","lspinfo","checkhealth",
        },
        buftypes = { "terminal","nofile","quickfix","prompt" },
      },
    }
  end,
}
