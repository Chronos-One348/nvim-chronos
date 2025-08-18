local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmt  = require("luasnip.extras.fmt").fmt


-- Snippets para React (JSX)
ls.add_snippets("javascriptreact", {
  s("ff", {
    t("const "), i(1, ""), t(" = () => {"),
    t({ "", "};" }),
  }),

  s("fx", {
    t("export const "), i(1, ""), t(" = () => {"),
    t({ "", "};" }),
  }),
})

ls.add_snippets("javascriptreact", {
  -- return ( <></> );
  s("rr", fmt([[
return (
  <>
    {}
  </>
);
]], { i(1) })),
})

-- Snippets para React (TSX)
ls.add_snippets("typescriptreact", {
  s("ff", {
    t("const "), i(1, ""), t(" = () => {"),
    t({ "", "};" }),
  }),

  s("fx", {
    t("export const "), i(1, ""), t(" = () => {"),
    t({ "", "};" }),
  }),
})

ls.add_snippets("typescriptreact", {
  -- return ( <></> );
  s("rr", fmt([[
return (
  <>
    {}
  </>
);
]], { i(1) })),
})
