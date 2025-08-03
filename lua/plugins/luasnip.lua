return {
  "L3MON4D3/LuaSnip",
  dependencies = { "saadparwaiz1/cmp_luasnip" },
  version = "v2.*",
  config = function()
    require("configs.plugins.luasnip.luasnip").setup()
  end,
}
