-- ========= LSP CONFIG (Vue v3 + vtsls funcionando juntos) =========
local lspconfig    = require('lspconfig')
local util         = require('lspconfig.util')
local capabilities = require('plugins.lsp').capabilities

-- --- Registro manual de vue_ls (compat con v3) ---
do
  local configs = require('lspconfig.configs')
  if not configs.vue_ls then
    configs.vue_ls = {
      default_config = {
        name = 'vue_ls',
        cmd = { 'vue-language-server', '--stdio' },
        filetypes = { 'vue' },
        root_dir = util.root_pattern('package.json'),
        init_options = { typescript = { tsdk = '' } }, -- se resuelve abajo
        before_init = function(_, config)
          if config.init_options
             and config.init_options.typescript
             and config.init_options.typescript.tsdk == '' then
            config.init_options.typescript.tsdk = util.get_typescript_server_path(config.root_dir)
          end
        end,
        -- Handler: vue_ls reenvía peticiones TS hacia vtsls (modelo v3)
        on_init = function(client)
          client.handlers['tsserver/request'] = function(_, result, ctx)
            local bufnr   = (ctx and ctx.bufnr) or 0
            local clients = vim.lsp.get_clients({ bufnr = bufnr, name = 'vtsls' })
            if #clients == 0 then
              vim.notify('vue_ls necesita vtsls en este buffer', vim.log.levels.ERROR)
              return
            end
            local ts = clients[1]
            local param             = result[1]
            local id, command, body = param[1], param[2], param[3]
            ts:exec_cmd({
              title = 'vue_request_forward',
              command = 'typescript.tsserverRequest',
              arguments = { command, body },
            }, { bufnr = bufnr }, function(_, r)
              client:notify('tsserver/response', { { id, r and r.body } })
            end)
          end
        end,
        single_file_support = true,
      },
    }
  end
end
-- --- fin registro manual ---

-- Ruta del paquete @vue/language-server instalado por Mason
local vue_ls_path = vim.fn.stdpath('data')
  .. '/mason/packages/vue-language-server/node_modules/@vue/language-server'

-- Plugin de Vue para vtsls (requisito en v3)
local vue_ts_plugin = {
  name = '@vue/typescript-plugin',
  location = vue_ls_path,
  languages = { 'vue' },
  configNamespace = 'typescript',
}

-- Signos/diagnósticos
local signs = {
  text = {
    [vim.diagnostic.severity.ERROR] = "",
    [vim.diagnostic.severity.WARN]  = "",
    [vim.diagnostic.severity.HINT]  = "",
    [vim.diagnostic.severity.INFO]  = "",
  },
}

vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = '' },
  update_in_insert = false,
  severity_sort = true,
  signs = signs,
  float = {
    border = 'rounded',
    source = 'always',
    header = '',
    format = function(d)
      local icon = signs.text[d.severity] or ''
      local msg  = d.message:gsub("[\n\r]", " ")
      return string.format('%s %s', icon, msg)
    end,
  },
})

-- Keymaps comunes por buffer
local function lsp_keymaps(bufnr)
  local opts   = { noremap = true, silent = true, buffer = bufnr }
  local keymap = vim.keymap.set

  keymap("n", "K",  vim.lsp.buf.hover, opts)
  keymap("n", "gd", vim.lsp.buf.definition, opts)
  keymap("n", "ga", "<C-o>", opts)
  keymap("n", "gD", vim.lsp.buf.declaration, opts)
  keymap("n", "L",  vim.diagnostic.open_float, opts)
  keymap("n", "]d", vim.diagnostic.goto_prev, opts)
  keymap("n", "[d", vim.diagnostic.goto_next, opts)
  keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  keymap("i", "<C-s>",       vim.lsp.buf.signature_help, { desc = "Signature Help" })
  keymap("n", "<C-s>",       vim.lsp.buf.signature_help, { desc = "Signature Help" })
end

-- on_attach genérico
local function on_attach(client, bufnr)
  if client.name == "vtsls" then
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end
  lsp_keymaps(bufnr)
end

-- on_attach para .vue — ¡NO despegar vtsls! (v3 necesita ambos)
local function on_attach_vue(client, bufnr)
  client.server_capabilities.documentFormattingProvider = false
  client.server_capabilities.documentRangeFormattingProvider = false
  lsp_keymaps(bufnr)
  vim.schedule(function()
    pcall(vim.api.nvim_exec2, "silent! doautocmd <nomodeline> User LspAttached", {})
  end)
end

-- Forzar winhighlight en floats del LSP
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview
vim.lsp.util.open_floating_preview = function(contents, syntax, opts, ...)
  opts = opts or {}
  opts.border = opts.border or "rounded"
  local bufnr, winnr = orig_util_open_floating_preview(contents, syntax, opts, ...)
  if winnr and vim.api.nvim_win_is_valid(winnr) then
    pcall(vim.api.nvim_set_option_value, "winhighlight",
      "NormalFloat:LspFloat,FloatBorder:LspFloatBorder",
      { win = winnr }
    )
  end
  return bufnr, winnr
end

-- Handlers
vim.lsp.handlers["textDocument/hover"] = function(_, result, ctx, config)
  config = config or {}
  config.border = config.border or "rounded"
  config.focus_id = ctx.method
  if not (result and result.contents) then return end
  local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
  lines = vim.lsp.util.trim_empty_lines(lines)
  if clean_markdown_code_blocks then lines = clean_markdown_code_blocks(lines) end
  if vim.tbl_isempty(lines) then return end
  return vim.lsp.util.open_floating_preview(lines, "markdown", config)
end

vim.lsp.handlers["textDocument/signatureHelp"] = function(_, result, ctx, config)
  config = config or {}
  config.border = config.border or "rounded"
  config.focus_id = ctx.method
  if not (result and result.signatures and result.signatures[1]) then return end
  local lines = vim.lsp.util.convert_signature_help_to_markdown_lines(result)
  lines = vim.lsp.util.trim_empty_lines(lines)
  if clean_markdown_code_blocks then lines = clean_markdown_code_blocks(lines) end
  if vim.tbl_isempty(lines) then return end
  return vim.lsp.util.open_floating_preview(lines, "markdown", config)
end

-- ==== Servidores “simples” ====
for _, server in ipairs({
  'cssls',
  'jsonls',
  'dockerls',
  'eslint',
  'emmet_language_server',
  'pyright',
}) do
  lspconfig[server].setup({ on_attach = on_attach, capabilities = capabilities })
end

-- Lua
lspconfig.lua_ls.setup({
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    lua = {
      diagnostics = { globals = { 'vim' } },
      telemetry   = { enable = false },
      workspace = {
        library = {
          vim.fn.stdpath('config') .. '/lua',
          vim.env.VIMRUNTIME .. '/lua',
        },
        checkThirdParty = false,
        maxpreload = 100,
        preloadFileSize = 100,
      },
    },
  },
})

lspconfig.vtsls.setup({
  on_attach = on_attach,
  capabilities = capabilities,
  root_dir = util.root_pattern('tsconfig.json', 'jsconfig.json', 'package.json', '.git'),
  filetypes = { 'typescript', 'javascript', 'typescriptreact', 'javascriptreact', 'vue' }, -- importante
  settings = {
    vtsls = {
      tsserver = {
        maxTsServerMemory = 4096,
        globalPlugins = { vue_ts_plugin }, -- requerido por vue_ls v3
      },
      experimental = {
        completion = { enableServerSideFuzzyMatch = true, entriesLimit = 100 },
      },
    },
    typescript = {
      format = { semicolons = "insert" },
      inlayHints = {
        enumMemberValues = true,
        functionLikeReturnTypes = true,
        parameterNames = { enabled = "literals" },
        parameterTypes = true,
        propertyDeclarationTypes = true,
        variableTypes = true,
      },
      preferences = {
        includePackageJsonAutoImports = "on",
        importModuleSpecifier = "non-relative",
        jsxAttributeCompletionStyle = "auto",
        quoteStyle = "single",
      },
      suggest = { completeFunctionCalls = true, autoImports = true },
    },
    javascript = {
      inlayHints = { parameterNames = { enabled = "literals" } },
      suggest    = { completeFunctionCalls = true, autoImports = true },
    },
  },
})

-- HTML
lspconfig.html.setup({
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes   = { "html", "ejs" },
})

-- Astro
lspconfig.astro.setup({
  on_attach = on_attach,
  capabilities = capabilities,
})

-- Tailwind (incluye .vue)
lspconfig.tailwindcss.setup({
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = { "vue", "typescriptreact", "javascriptreact", "css", "html" },
  root_dir = util.root_pattern(
    "tailwind.config.js","tailwind.config.ts","postcss.config.js","package.json",".git"
  ),
})
-- ========= FIN LSP CONFIG =========
