local ls  = require("luasnip")
local s   = ls.snippet
local t   = ls.text_node
local i   = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt

-- =================
-- TypeScript (.ts)
-- =================
ls.add_snippets("typescript", {
  -- ff: const name = () => { ... };
  s("ff", {
    t("const "), i(1, "fnName"), t(" = () => {"),
    t({ "", "};" }),
  }),

  -- fx: export const name = () => { ... };
  s("fx", {
    t("export const "), i(1, "fnName"), t(" = () => {"),
    t({ "", "};" }),
  }),

  -- dbs: describe(...) boilerplate
  s("dbs", fmt([[
describe('{}',() => {{
  {}
}});
]], {
    i(1, "description"),
    i(2, "// code"),
  })),

  -- tt: it/test(...) boilerplate
  s("tt", fmt([[
it('{}',() => {{
  {}
}});
]], {
    i(1, "should ..."),
    i(2, "// code"),
  })),

  -- exp: expect(...) snippet
  s("exp", fmt([[expect({}).{}({})]], {
    i(1, "value"),
    i(2, "toBe"),
    i(3, "expected"),
  })),
})

-- ==========
-- Vue (.vue)
-- ==========
ls.add_snippets("vue", {
  -- ff: const name = () => { ... }; (para usar dentro del <script>)
  s("ff", {
    t("const "), i(1, "fnName"), t(" = () => {"),
    t({ "", "};" }),
  }),

  -- fx: export const name = () => { ... }; (para usar dentro del <script>)
  s("fx", {
    t("export const "), i(1, "fnName"), t(" = () => {"),
    t({ "", "};" }),
  }),

  -- sp: solo bloque <script setup lang="ts"> (sin template ni style)
  s("sp", fmt([[
<script lang="ts" setup>
{}
</script>
]], {
    i(1, "// lógica aquí (imports, defineProps/defineEmits, refs, etc.)"),
  })),

  -- dbs: describe(...) boilerplate (para tests en .vue con <script>)
  s("dbs", fmt([[
describe('{}', () => {{
  {}
}})
]], {
    i(1, "description"),
    i(2, "// code"),
  })),

  -- tt: it/test(...) boilerplate
  s("tt", fmt([[
it('{}', () => {{
  {}
}})
]], {
    i(1, "should ..."),
    i(2, "// code"),
  })),

  -- exp: expect(...) snippet
  s("exp", fmt([[expect({}).{}({})]], {
    i(1, "value"),
    i(2, "toBe"),
    i(3, "expected"),
  })),
})
