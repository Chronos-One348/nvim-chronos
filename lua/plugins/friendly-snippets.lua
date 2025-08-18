return {
  {
    "rafamadriz/friendly-snippets",
    event = "VeryLazy",
    config = function()
      -- Carga solo los lenguajes que necesitas
      require("luasnip.loaders.from_vscode").lazy_load({
        include = { "javascript", "javascriptreact", "typescript", "typescriptreact", "html", "css" },
      })

      -- Extiende TSX para heredar snippets de React y HTML
      local ls = require("luasnip")
      ls.filetype_extend("typescriptreact", { "javascriptreact", "html" })
    end,
  }
}
