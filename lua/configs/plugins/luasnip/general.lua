local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node


-- Snippets generales para todos los lenguajes
ls.add_snippets("all", {
  s("todo", {
    t("// TODO: "), i(1, "descripción"),
  }),

  s("cl", {
    t("console.log("), i(1, "value"), t(");"),
  }),
})
