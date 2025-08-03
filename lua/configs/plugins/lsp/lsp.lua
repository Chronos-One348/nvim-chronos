local lspconfig    = require('lspconfig')
local capabilities = require('plugins.lsp').capabilities


local signs = {
  text = {
    [vim.diagnostic.severity.ERROR] = "",
    [vim.diagnostic.severity.WARN]  = "",
    [vim.diagnostic.severity.HINT]  = "",
    [vim.diagnostic.severity.INFO]  = "",
  },
}

vim.diagnostic.config({
  virtual_text = {
    spacing = 2,
    prefix = '',
  },

  update_in_insert = false,
  severity_sort = true,
  signs = signs,

  float = {
    border = 'rounded',
    source = 'always',
    header = '',
    format = function(diagnostic)
      local icon = signs.text[diagnostic.severity] or ''
      local message = diagnostic.message:gsub("[\n\r]", " ")
      return string.format('%s %s',icon, message)
    end,
  },
})

local function lsp_keymaps(bufnr)
  local opts   = {noremap = true, silent = true, buffer = bufnr}
  local keymap = vim.keymap.set

  keymap("n", "K", vim.lsp.buf.hover, opts)
  keymap("n", "gd", vim.lsp.buf.definition, opts)
  keymap("n", "ga", "<C-o>", opts)
  keymap("n", "gD", vim.lsp.buf.declaration, opts)
  keymap("n", "L", vim.diagnostic.open_float, opts)
  keymap("n", "]d", vim.diagnostic.goto_prev, opts)
  keymap("n", "[d", vim.diagnostic.goto_next, opts)
end

local function on_attach(client, bufnr)
  lsp_keymaps(bufnr)
end


-- ⬇️ CAMBIO: reemplazo completo del wrapper para forzar winhighlight en floats del LSP
local orig_util_open_floating_preview = vim.lsp.util.open_floating_preview

vim.lsp.util.open_floating_preview = function(contents, syntax, opts, ...)
  opts = opts or {}
  opts.border = opts.border or "rounded"  -- (igual que antes)

  -- Abrimos el float primero
  local bufnr, winnr = orig_util_open_floating_preview(contents, syntax, opts, ...)

  -- ⬇️ NUEVO: mapeo de highlights de la ventana para usar tus grupos específicos del LSP
  if winnr and vim.api.nvim_win_is_valid(winnr) then
    -- Esto hace que:
    --   - el texto del float use LspFloat (que ya seteas en chronos/highlights/lsp.lua)
    --   - el borde del float use LspFloatBorder (tu color lsp.border)
    pcall(vim.api.nvim_set_option_value, "winhighlight",
      "NormalFloat:LspFloat,FloatBorder:LspFloatBorder",
      { win = winnr }
    )
  end

  return bufnr, winnr
end
-- ⬆️ FIN CAMBIO

vim.lsp.handlers["textDocument/hover"] = function(_, result, ctx, config)
  config = config or {}
  config.border = config.border or "rounded"
  config.focus_id = ctx.method
  if not (result and result.contents) then return end
  local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
  lines = vim.lsp.util.trim_empty_lines(lines)
  lines = clean_markdown_code_blocks(lines)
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
  lines = clean_markdown_code_blocks(lines)
  if vim.tbl_isempty(lines) then return end
  return vim.lsp.util.open_floating_preview(lines, "markdown", config)
end

local servers = {
  'cssls',
  'jsonls',
  'dockerls',
  'eslint',
  'emmet_language_server',
}

for _, server in ipairs(servers) do
  lspconfig[server].setup({
    on_attach = on_attach,
    capabilities = capabilities,
  })
end


lspconfig.lua_ls.setup({
  on_attach = on_attach,
  capabilities = capabilities,

  settings = {
    lua = {
      diagnostics = {globals = {'vim'}},
      telemetry = {enable = false},
      workspace = {
        library = {
          vim.fn.stdpath('config') .. '/lua',
          vim.env.VIMRUNTIME .. '/lua',
        },
        checkThirdParty = false,
        maxpreload =      100,
        preloadFileSize = 100,
      },
    },
  },
})
