-- ~/.config/nvim/lua/chronos/highlights/mason.lua
local set_hl = vim.api.nvim_set_hl

local M = {}

-- ⬇️ NUEVO: función que setea winhighlight en una ventana específica
local function set_mason_winhighlight(win)
  if not win or not vim.api.nvim_win_is_valid(win) then return end
  pcall(
    vim.api.nvim_set_option_value,
    "winhighlight",
    "Normal:MasonNormal,NormalFloat:MasonNormal,FloatBorder:MasonBorder",
    { win = win }
  )
end

-- ⬇️ CAMBIO: capturamos el ID de la ventana de Mason y aplicamos luego (robusto)
local function on_mason_open()
  local win = vim.api.nvim_get_current_win()
  vim.defer_fn(function()
    set_mason_winhighlight(win)
  end, 40)
end

function M.apply()
  local colors = require("chronos.colors").current
  local border =  colors.mason.border
  local base    = colors.base
  local visual  = colors.visual
  local header  = colors.mason.header
  local accent  = colors.mason.accent
  local muted   = colors.mason.muted
  local info    = colors.mason.info
  local success = colors.mason.success
  local warn    = colors.mason.warn
  local error   = colors.mason.error

  -- texto base y borde de Mason
  set_hl(0, "MasonNormal", { bg = "NONE", fg = accent })  -- texto principal
  set_hl(0, "MasonBorder", { bg = "NONE", fg = border })  -- ⬅️ color del borde

  -- títulos / encabezados
  set_hl(0, "MasonHeader",          { bg = "NONE", fg = header, bold = true })
  set_hl(0, "MasonHeaderSecondary", { bg = "NONE", fg = accent, bold = true })
  set_hl(0, "MasonHeading",         { bg = "NONE", fg = header, bold = true })
  set_hl(0, "MasonTitle",           { bg = "NONE", fg = header, bold = true })

  -- estados / info
  set_hl(0, "MasonMuted",    { bg = "NONE", fg = muted,   italic = true })
  set_hl(0, "MasonHighlight",{ bg = "NONE", fg = accent,  bold = true })
  set_hl(0, "MasonInfo",     { bg = "NONE", fg = info })
  set_hl(0, "MasonSuccess",  { bg = "NONE", fg = success })
  set_hl(0, "MasonWarning",  { bg = "NONE", fg = warn })
  set_hl(0, "MasonError",    { bg = "NONE", fg = error })

  -- bloques destacados
  set_hl(0, "MasonHighlightBlock",     { bg = visual, fg = base })
  set_hl(0, "MasonHighlightBlockBold", { bg = visual, fg = base, bold = true })
  set_hl(0, "MasonMutedBlock",         { bg = "NONE", fg = muted })
  set_hl(0, "MasonMutedBlockBold",     { bg = "NONE", fg = muted, bold = true })
  set_hl(0, "MasonLink",               { bg = "NONE", fg = accent, underline = true })

  -- ⬇️ CAMBIO: autocmd usa el callback que captura la ventana correcta
  local aug = vim.api.nvim_create_augroup("chronos_mason_winhl", { clear = true })
  vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter" }, {
    group = aug,
    pattern = "mason",
    callback = on_mason_open,
  })

  -- ⬇️ NUEVO: si cambias de esquema y Mason está abierto, vuelve a mapear
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = aug,
    callback = function()
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == "mason" then
          set_mason_winhighlight(win)
        end
      end
    end,
  })
end

return M
