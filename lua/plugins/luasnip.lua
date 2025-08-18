return {
  "L3MON4D3/LuaSnip",
  dependencies = { "saadparwaiz1/cmp_luasnip" },
  version = "v2.*",
  config = function()
    require("configs.plugins.luasnip.luasnip").setup()
    require("luasnip.loaders.from_vscode").lazy_load()
    require("configs.plugins.luasnip.react")
    require("configs.plugins.luasnip.general")
  end,
}
