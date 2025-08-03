local M = {}

local function load_theme(name)
  local ok, theme = pcall(require, "chronos.themes." .. name)
  if not ok then
    theme = {
      base   = "#000000",
      visual = "#444444",
      lualine = { fg = "#ffffff", inactive_fg = "#888888", bg = "NONE" },
      lsp     = { border = "#666666" },
    }
  end
  return theme
end

local cached_name, cached_theme

function M.get()
  local name = vim.g.colors_name or "default"
  if name ~= cached_name then
    cached_name, cached_theme = name, load_theme(name)
  end
  return cached_theme
end

-- compat: que `require(...).current` siga funcionando pero dinámico
M.current = setmetatable({}, {
  __index = function(_, k) return M.get()[k] end
})

return M
