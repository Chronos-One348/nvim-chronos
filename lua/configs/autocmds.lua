local highlights = require("chronos.highlights")
local augroup = vim.api.nvim_create_augroup("custom_autocmds", { clear = true })

-- Aplicar highlights al cambiar esquema de colores
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = highlights.apply,
})

-- Aplicar highlights al iniciar Neovim
vim.api.nvim_create_autocmd("VimEnter", {
  group = augroup,
  callback = function()
    vim.defer_fn(highlights.apply, 50)
  end,
})

-- Resaltar al hacer yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank({ higroup = "YankHighlight", timeout = 300 })
  end,
})

-- Aplicar winhighlight solo en ventanas normales (ignora floats)
vim.api.nvim_create_autocmd({ "VimEnter", "BufWinEnter", "WinNew" }, {
  group = augroup,
  callback = function()
    local win = vim.api.nvim_get_current_win()
    if not vim.api.nvim_win_is_valid(win) then return end

    -- ⛔️ No aplicar en ventanas flotantes
    local cfg = vim.api.nvim_win_get_config(win)
    if cfg and cfg.relative ~= "" then return end

    local map = table.concat({
      "CursorLine:ChronosCursorLine",
      "CursorLineNr:ChronosCursorLineNr",
      "Visual:ChronosVisual",
      "ColorColumn:ChronosColorColumn",
      -- Sin FloatBorder aquí, para que cada plugin maneje su borde
    }, ",")

    pcall(vim.api.nvim_set_option_value, "winhighlight", map, { scope = "local", win = win })
  end,
})

-- Configuración para indent guides personalizados
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = function()
    vim.api.nvim_set_hl(0, "ChronosIndent", { fg = "#ffffff", nocombine = true })
  end,
})

vim.api.nvim_set_hl(0, "ChronosIndent", { fg = "#ffffff", nocombine = true })

local aug = vim.api.nvim_create_augroup("chronos_statusline_transparent", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = aug,
  callback = function()
    for _, g in ipairs({ "StatusLine", "StatusLineNC", "TabLine", "TabLineFill", "TabLineSel" }) do
      pcall(vim.api.nvim_set_hl, 0, g, { bg = "NONE" })
    end
  end,
})


vim.api.nvim_create_autocmd({"FileType"}, {
  pattern = {"javascript", "javascriptreact", "typescript", "typescriptreact"},
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end
})
