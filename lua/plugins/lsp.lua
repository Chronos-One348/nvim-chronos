return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'mason-org/mason.nvim',
    'folke/lazydev.nvim',
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    require('mason').setup()
    require('lazydev').setup()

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
        header = '',
        format = function(d)
          local icon = signs.text[d.severity] or ''
          local msg  = d.message:gsub("[\n\r]", " ")
          return string.format('%s %s', icon, msg)
        end,
      },
    })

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

    ----------------------------------------------------------------------
    -- Capabilities (mejoran completado/auto-import). Requiere cmp-nvim-lsp.
    ----------------------------------------------------------------------
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    local ok_cmp, cmp_lsp = pcall(require, 'cmp_nvim_lsp')
    if ok_cmp then
      capabilities = cmp_lsp.default_capabilities(capabilities)
    end
    -- asegúrate de soportar snippets y additionalTextEdits
    capabilities.textDocument.completion.completionItem.snippetSupport = true
    capabilities.textDocument.completion.completionItem.resolveSupport = {
      properties = { 'documentation', 'detail', 'additionalTextEdits' },
    }

    ----------------------------------------------------------------------
    -- on_attach: keymaps básicos
    ----------------------------------------------------------------------
    local function on_attach(client, bufnr)
      local o = { buffer = bufnr }
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition, o)
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, o)
      vim.keymap.set('n', 'gr', vim.lsp.buf.references, o)
      vim.keymap.set({ 'n','v' }, '<space>ca', vim.lsp.buf.code_action, o)
      vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, o)
      vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format({ async = true }) end, o)
      vim.keymap.set("n", "ga", "<C-o>", opts)
      vim.keymap.set("n", "L",  vim.diagnostic.open_float, opts)
      vim.keymap.set("n", "]d", vim.diagnostic.goto_prev, opts)
      vim.keymap.set("n", "[d", vim.diagnostic.goto_next, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "<C-s>",       vim.lsp.buf.signature_help, { desc = "Signature Help" })
    end

    ----------------------------------------------------------------------
    -- vue_ls (resolver nuevo de lspconfig)
    ----------------------------------------------------------------------
    vim.lsp.config('vue_ls', {
      capabilities = capabilities,
      on_attach = on_attach,
      cmd = { 'vue-language-server', '--stdio' },
      filetypes = { 'vue' },
      root_markers = { 'package.json' },
    })
    vim.lsp.enable('vue_ls')

    ----------------------------------------------------------------------
    -- vtsls + @vue/typescript-plugin (TypeScript para Vue)
    ----------------------------------------------------------------------
    local vue_ls_path = vim.fn.stdpath('data')
      .. '/mason/packages/vue-language-server/node_modules/@vue/language-server'

    vim.lsp.config('vtsls', {
      on_attach = on_attach,
      capabilities = capabilities,
      cmd = { 'vtsls', '--stdio' },
      filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
      settings = {
        vtsls = {
          tsserver = {
            maxTsServerMemory = 4096,
            globalPlugins = {
              {
                name = '@vue/typescript-plugin',
                location = vue_ls_path,
                languages = { 'vue' },
                configNamespace = 'typescript',
              },
            },
          },
        },
        typescript = {
          inlayHints = {
            parameterNames = { enabled = 'literals' },
            parameterTypes = { enabled = true },
            variableTypes = { enabled = true },
            propertyDeclarationTypes = { enabled = true },
            functionLikeReturnTypes = { enabled = true },
            enumMemberValues = { enabled = true },
          },
          preferences = { includePackageJsonAutoImports = 'auto' },
        },
        javascript = {
          inlayHints = { parameterNames = { enabled = 'literals' } },
        },
      },
    })
    vim.lsp.enable('vtsls')

    ----------------------------------------------------------------------
    -- lua_ls (Neovim) y tailwindcss
    ----------------------------------------------------------------------
    vim.lsp.config('lua_ls', {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        Lua = {
          workspace = { checkThirdParty = false },
          telemetry = { enable = false },
        },
      },
    })
    vim.lsp.enable('lua_ls')

    vim.lsp.config('tailwindcss', {
      capabilities = capabilities,
      on_attach = on_attach,
    })
    vim.lsp.enable('tailwindcss')

    ----------------------------------------------------------------------
    -- HTML y CSS
    ----------------------------------------------------------------------
    vim.lsp.config('html', {
      capabilities = capabilities,
      on_attach = on_attach,
      filetypes = {'html', 'ejs'}
    })
    vim.lsp.enable('html')

    vim.lsp.config('cssls', {
      capabilities = capabilities,
      on_attach = on_attach,
    })
    vim.lsp.enable('cssls')
  end,
}
