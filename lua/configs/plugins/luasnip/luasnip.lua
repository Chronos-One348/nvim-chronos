-- lua/configs/plugins/luasnip/luasnip.lua
local M = {}

function M.setup()
  local ls = require("luasnip")

  ls.config.set_config({
    history = true,
    updateevents = "TextChanged,TextChangedI",
    enable_autosnippets = false,
    region_check_events = "CursorMoved,CursorHold,InsertEnter",
    delete_check_events  = "TextChanged,InsertLeave",
  })

  -- Keymaps de navegación de snippets (no pisan tu cmp)
  -- Salto a siguiente/previo placeholder
  vim.keymap.set({ "i", "s" }, "<C-l>", function()
    if ls.expand_or_jumpable() then ls.expand_or_jump() end
  end, { desc = "LuaSnip expand/jump" })

  vim.keymap.set({ "i", "s" }, "<C-h>", function()
    if ls.jumpable(-1) then ls.jump(-1) end
  end, { desc = "LuaSnip jump back" })

  -- Cambiar elección en choice nodes (complementa tu <C-j> en cmp)
  vim.keymap.set({ "i", "s" }, "<C-u>", function()
    if ls.choice_active() then ls.change_choice(1) end
  end, { desc = "LuaSnip choice +1" })

  -- Carga tus snippets locales
  pcall(require, "configs.plugins.luasnip.react")
  pcall(require, "configs.plugins.luasnip.general")
end

return M
