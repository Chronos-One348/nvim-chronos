-- ~/.config/nvim/lua/chronos/highlights/lazy.lua
local set_hl = vim.api.nvim_set_hl

local M = {}

-- Aplica winhighlight a la ventana de Lazy
local function set_lazy_winhighlight(win)
  if not win or not vim.api.nvim_win_is_valid(win) then return end
  pcall(
    vim.api.nvim_set_option_value,
    "winhighlight",
    "Normal:LazyNormal,NormalFloat:LazyNormal,FloatBorder:LazyBorder",
    { win = win }
  )
end -- <- end de set_lazy_winhighlight

-- Captura la ventana al abrir Lazy y aplica el mapeo
local function on_lazy_open()
  local win = vim.api.nvim_get_current_win()
  vim.defer_fn(function()
    set_lazy_winhighlight(win)
  end, 40)
end -- <- end de on_lazy_open

function M.apply()
  local colors = require("chronos.colors").current
  local base   = colors.base
  local visual = colors.visual
  local border = colors.lazy.border
  local title  = colors.lazy.title
  local accent = colors.lazy.accent
  local muted  = colors.lazy.muted

  -- Borde y texto de Lazy
  set_hl(0, "LazyNormal", { bg = "NONE", fg = accent })
  set_hl(0, "LazyBorder", { bg = "NONE", fg = border  }) -- << borde

  -- Resto de grupos (opcional)
  set_hl(0, "LazyH1",     { bg = "NONE", fg = title,  bold = true })
  set_hl(0, "LazyH2",     { bg = "NONE", fg = accent, bold = true })
  set_hl(0, "LazyButton",       { bg = "NONE",  fg = accent })
  set_hl(0, "LazyButtonActive", { bg = visual,  fg = base,   bold = true })
  set_hl(0, "LazyComment",      { bg = "NONE",  fg = muted,  italic = true })
  set_hl(0, "LazySpecial",      { bg = "NONE",  fg = accent })
  set_hl(0, "LazyReasonEvent",  { bg = "NONE",  fg = accent })
  set_hl(0, "LazyReasonPlugin", { bg = "NONE",  fg = title  })
  set_hl(0, "LazyProgressDone", { bg = "NONE",  fg = accent })
  set_hl(0, "LazyProgressTodo", { bg = "NONE",  fg = muted  })

  -- Autocmds para aplicar el winhighlight en la ventana correcta de Lazy
  local aug = vim.api.nvim_create_augroup("chronos_lazy_winhl", { clear = true })

  vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter" }, {
    group = aug,
    pattern = "lazy",
    callback = on_lazy_open,
  })

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = aug,
    callback = function()
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == "lazy" then
          set_lazy_winhighlight(win)
        end
      end
    end,
  })
end -- <- end de M.apply

return M -- <- no lo borres :)
