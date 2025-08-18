-- === Vue 3 + TS (Híbrido) sólido con auto-fallback vue_ls/volar ===
local lspconfig = require('lspconfig')
local util      = require('lspconfig.util')

-- 1) Detecta si tu lspconfig tiene vue_ls; si no, usa volar
local has_vue_ls = false
do
  local ok, cfgs = pcall(function() return require('lspconfig').server_configurations end)
  if ok and cfgs and cfgs['vue_ls'] then has_vue_ls = true
  else
    -- fallback adicional por si la API difiere
    local ok2, configs = pcall(require, 'lspconfig.configs')
    if ok2 and configs and configs['vue_ls'] then has_vue_ls = true end
  end
end
local VUE_SERVER = has_vue_ls and 'vue_ls' or 'volar'  -- 👈 este es el nombre que usaremos

-- 2) Ruta al plugin TS de Vue desde Mason v2 (si usas Mason)
--    Si lo instalaste global: cambia esta ruta por `vim.fn.stdpath('data') .. '/mason/...` -> '/usr/local/lib/node_modules/@vue/language-server' etc.
local vue_ls_path = vim.fn.stdpath('data')
  .. '/mason/packages/vue-language-server/node_modules/@vue/language-server'

-- 3) Plugin de Vue para (v)tsls (híbrido)
local vue_ts_plugin = {
  name            = '@vue/typescript-plugin',
  location        = vue_ls_path,    -- ⬅️ confirma que existe
  languages       = { 'vue' },
  configNamespace = 'typescript',
}

-- 4) Hooks comunes
local capabilities = require('plugins.lsp').capabilities

local function on_attach_vue(client, bufnr)
  -- No formatear con el LSP de Vue
  client.server_capabilities.documentFormattingProvider = false
  client.server_capabilities.documentRangeFormattingProvider = false

  -- ⬅️ Parche semantic tokens (cambio desde 3.0.2): vue_ls los maneja,
  --    apágalos en el cliente TS para buffers .vue (lo hacemos en vtsls abajo)
  if client.name == VUE_SERVER then
    -- Asegura full = true en vue_ls (>=3.0.5 ya viene por defecto)
    if client.server_capabilities.semanticTokensProvider
      and client.server_capabilities.semanticTokensProvider.full == nil
    then
      client.server_capabilities.semanticTokensProvider.full = true
    end
  end

  -- tus keymaps
  -- lsp_keymaps(bufnr) -- si ya lo tienes definido
end

local function on_attach_ts(client, bufnr)
  -- evita conflicto de formato: usamos prettier/biome/conform
  client.server_capabilities.documentFormattingProvider = false
  client.server_capabilities.documentRangeFormattingProvider = false

  -- ⬅️ Apaga semantic tokens en TS si el buffer es .vue (para no pisar a vue_ls)
  if vim.bo[bufnr].filetype == 'vue' and client.server_capabilities.semanticTokensProvider then
    client.server_capabilities.semanticTokensProvider.full = false
  end

  -- tus keymaps
  -- lsp_keymaps(bufnr)
end

-- 5) Server de Vue (vue_ls o volar según detección)
lspconfig[VUE_SERVER].setup({
  on_attach   = on_attach_vue,
  capabilities = capabilities,
  init_options = {
    vue = { hybridMode = true }, -- ⚠️ desde 3.0.0: no takeover; sólo HTML/CSS
  },
  root_dir = util.root_pattern('pnpm-workspace.yaml','yarn.lock','package.json','.git'),
})

-- 6) VTSLS con el plugin de Vue (para TS en .vue)
lspconfig.vtsls.setup({
  on_attach   = on_attach_ts,
  capabilities = capabilities,
  root_dir    = util.root_pattern('tsconfig.json','jsconfig.json','package.json','.git'),
  filetypes   = { 'typescript','javascript','typescriptreact','javascriptreact','vue' },
  settings = {
    vtsls = {
      tsserver = {
        maxTsServerMemory = 4096,
        globalPlugins = { vue_ts_plugin }, -- ⬅️ clave del híbrido
      },
      experimental = { completion = { enableServerSideFuzzyMatch = true } },
    },
    typescript = {
      suggest = { completeFunctionCalls = true, autoImports = true },
      preferences = {
        includePackageJsonAutoImports = 'on',
        importModuleSpecifier = 'non-relative',
        quoteStyle = 'single',
      },
      inlayHints = {
        enumMemberValues = true, functionLikeReturnTypes = true,
        parameterNames = { enabled = 'literals' }, parameterTypes = true,
        propertyDeclarationTypes = true, variableTypes = true,
      },
    },
    javascript = {
      suggest = { completeFunctionCalls = true, autoImports = true },
      inlayHints = { parameterNames = { enabled = 'literals' } },
    },
  },
})
