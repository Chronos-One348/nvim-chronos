---@diagnostic disable: missing-fields
local cmp = require('cmp')
local luasnip = require('luasnip')
local cmp_autopairs = require('nvim-autopairs.completion.cmp')

local M = {}

function M.setup()
  cmp.setup({
    preselect = cmp.PreselectMode.None,          -- evita autoselección “pegajosa”
    completion = { completeopt = 'menu,menuone,noinsert' },

    window = {
      completion    = {
        border = 'rounded',
        winhighlight = 'Normal:Pmenu,FloatBorder:CmpBorder,CursorLine:PmenuSel,Search:None',
      },
      documentation = {
        border = 'rounded',
        winhighlight = 'NormalFloat:CmpDocumentation,FloatBorder:CmpDocumentationBorder',
      },
    },

    -- 🔽 CLAVE: ordena resultados priorizando LSP y kinds útiles
    sorting = {
      priority_weight = 2,
      comparators = {
        cmp.config.compare.offset,
        cmp.config.compare.exact,
        cmp.config.compare.score,

        -- 1) Prefiere source nvim_lsp > luasnip > path > buffer
        function(a, b)
          local order = { nvim_lsp = 1, luasnip = 2, path = 3, buffer = 4 }
          local da = order[a.source.name] or 100
          local db = order[b.source.name] or 100
          if da ~= db then return da < db end
        end,

        -- 2) Baja los kinds “Text/Snippet”, sube Function/Method/Variable/Class/Interface
        function(a, b)
          local k = cmp.lsp.CompletionItemKind
          local weight = {
            [k.Method] = 1, [k.Function] = 1, [k.Constructor] = 1,
            [k.Field] = 2, [k.Variable] = 2, [k.Property] = 2,
            [k.Class] = 3, [k.Interface] = 3, [k.Module] = 3,
            [k.Enum] = 4, [k.EnumMember] = 4, [k.Struct] = 4,
            [k.Keyword] = 5, [k.Operator] = 5, [k.Unit] = 6, [k.Value] = 6,
            [k.File] = 7, [k.Folder] = 7, [k.Color] = 7,
            [k.Snippet] = 98, [k.Text] = 99, -- 👈 al fondo
          }
          local ka = weight[a:get_kind()] or 50
          local kb = weight[b:get_kind()] or 50
          if ka ~= kb then return ka < kb end
        end,

        cmp.config.compare.recently_used,
        cmp.config.compare.locality,
        cmp.config.compare.kind,
        cmp.config.compare.length,
        cmp.config.compare.order,
      },
    },

    formatting = {
      format = function(entry, vim_item)
        -- tu lógica Tailwind/Color se mantiene igual
        local KIND_ICONS = {
          Tailwind = '󰹞󰹞󰹞󰹞󰹞󰹞󰹞󰹞',
          Color = ' ',
          Snippet = ' ',
        }
        if vim_item.kind == 'Color' and entry.completion_item.documentation then
          local _, _, r, g, b = string.find(entry.completion_item.documentation, '^rgb%((%d+), (%d+), (%d+)')
          local color
          if r and g and b then
            color = string.format('%02x', r) .. string.format('%02x', g) .. string.format('%02x', b)
          else
            color = entry.completion_item.documentation:gsub('#', '')
          end
          local group = 'Tw_' .. color
          if vim.api.nvim_call_function('hlID', { group }) < 1 then
            vim.api.nvim_command('highlight ' .. group .. ' guifg=#' .. color)
          end
          vim_item.kind = KIND_ICONS.Tailwind
          vim_item.kind_hl_group = group
          return vim_item
        end
        vim_item.kind = KIND_ICONS[vim_item.kind] or vim_item.kind
        return vim_item
      end,
    },

    snippet = {
      expand = function(args) luasnip.lsp_expand(args.body) end,
    },
mapping = {
      ['<C-e>'] = cmp.mapping.abort(),
      ['<C-j>'] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        elseif luasnip.choice_active() then
          luasnip.change_choice(1)
        else
          fallback()
        end
      end, { 'i', 's' }),
      ['<C-k>'] = cmp.mapping.select_prev_item(),
      ['<C-y>'] = cmp.mapping.confirm { behavior = cmp.ConfirmBehavior.Insert, select = true },
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }),
    },

    -- 🔽 CLAVE: amordaza buffer, prioriza LSP
    sources = cmp.config.sources({
      { name = 'nvim_lsp' },                        -- primero LSP
      { name = "nvim_lsp_signature_help" }, -- 👈 activa la fuente
      { name = 'luasnip' },
      { name = 'path' },
      {
        name = 'buffer',
        keyword_length = 4,                         -- pide más letras para sugerir
        option = {
          get_bufnrs = function()                   -- solo buffers visibles
            local bufs = {}
            for _, win in ipairs(vim.api.nvim_list_wins()) do
              bufs[vim.api.nvim_win_get_buf(win)] = true
            end
            return vim.tbl_keys(bufs)
          end,
        },
        max_item_count = 5,                         -- menos “Text”
      },
    }),
  })

  cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done { map_char = { tex = '' } })

  -- filetypes y cmdline igual que los tenías…
  cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({ { name = 'git' } }, { { name = 'buffer', keyword_length = 5 } })
  })

  cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = { { name = 'buffer', keyword_length = 3 } }
  })

  cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({ { name = 'path' } }, { { name = 'cmdline' } })
  })
end

return M
