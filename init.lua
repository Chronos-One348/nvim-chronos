require('configs.settings')
require('configs.mappings')
require('configs.lazy')
require('configs.autocmds')

local function disable_word_glow()
  for _, g in ipairs({
    "LspReferenceText", "LspReferenceRead", "LspReferenceWrite", -- LSP
    "IlluminatedWordText", "IlluminatedWordRead", "IlluminatedWordWrite", -- illuminate
    "MiniCursorword", "MiniCursorwordCurrent", -- mini.cursorword
    "TSDefinition", "TSDefinitionUsage", -- treesitter-refactor (por si acaso)
  }) do
    pcall(vim.api.nvim_set_hl, 0, g, { bg = "NONE", sp = "NONE", underline = false })
    -- Alternativa dura: enlazar a Normal
    -- pcall(vim.api.nvim_set_hl, 0, g, { link = "Normal" })
  end
end

disable_word_glow()
vim.api.nvim_create_autocmd({ "ColorScheme", "LspAttach" }, {
  callback = disable_word_glow,
})
