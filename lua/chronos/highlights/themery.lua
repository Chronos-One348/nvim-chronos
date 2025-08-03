local set_hl = vim.api.nvim_set_hl

local M = {}

local function apply_themery_winhl()
  local ok, win = pcall(vim.api.nvim_get_current_win)
  if not ok or not vim.api.nvim_win_is_valid(win) then return end

  -- winhighlight solo para esta ventana
  vim.api.nvim_set_option_value(
    "winhighlight",
    table.concat({
      "Normal:ThemeryNormal",
      "NormalFloat:ThemeryNormal",
      "FloatBorder:ThemeryBorder",
      "CursorLine:ThemeryCursor",
      "Title:ThemeryTitle",
    }, ","),
    { win = win }
  )

  -- Cursorline solo dentro de Themery
  vim.api.nvim_set_option_value("cursorline", true, { win = win })
end

function M.apply()
  local colors = require("chronos.colors").current

  set_hl(0, "ThemeryNormal", { bg = "none",  fg = colors.themery.text, bold = true })
  set_hl(0, "ThemeryBorder", { bg = "none",  fg = colors.themery.border })
  set_hl(0, "ThemeryCursor", { bg = colors.themery.linebg,  fg = colors.themery.text, bold = true })
  set_hl(0, "ThemeryTitle",  { bg = "none",  fg = colors.themery.title, bold = true })

  -- Asegurar el mapeo cuando se abre Themery (el ft suele ser "themery")
  local aug = vim.api.nvim_create_augroup("chronos_themery_winhl", { clear = true })
  vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter" }, {
    group = aug,
    pattern = { "themery", "Themery" },
    callback = function() vim.defer_fn(apply_themery_winhl, 30) end,
  })

  -- Comando manual por si quieres forzarlo
  vim.api.nvim_create_user_command("ChronosThemeryFixBorder", apply_themery_winhl, {})
end

return M
