local lspconfig = require('lspconfig')
local capabilities = require('plugins.lsp').capabilities

lspconfig.vue_ls.setup({
  on_attach = function(client, bufnr)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
    -- tus keymaps genéricos aquí si quieres
  end,
  capabilities = capabilities,
  filetypes = { 'vue', 'javascript', 'typescript', 'javascriptreact', 'typescriptreact', 'json' },
  init_options = {
    vue = {
      hybridMode = false,
    },
  },
})
