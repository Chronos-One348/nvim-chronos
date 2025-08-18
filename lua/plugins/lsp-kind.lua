return {
  {
    "onsails/lspkind.nvim",
    config = function()
      local lspkind = require("lspkind")
      local cmp = require("cmp")

      local base_format = lspkind.cmp_format({
        mode = "symbol_text",
        maxwidth = 50,
        ellipsis_char = "…",
        show_labelDetails = true,
      })

      cmp.setup({
        formatting = {
          format = function(entry, vim_item)
            -- 1) Aplica lspkind
            vim_item = base_format(entry, vim_item)

            -- 2) Tu lógica de Tailwind/Color se mantiene:
            local KIND_ICONS = { Tailwind = '󰹞󰹞󰹞󰹞󰹞󰹞󰹞󰹞', Color = ' ', Snippet = ' ' }
            if vim_item.kind == 'Color' and entry.completion_item.documentation then
              local _, _, r, g, b = string.find(entry.completion_item.documentation, '^rgb%((%d+), (%d+), (%d+)')
              local color = (r and g and b)
                and (string.format('%02x', r) .. string.format('%02x', g) .. string.format('%02x', b))
                or (entry.completion_item.documentation:gsub('#', ''))
              local group = 'Tw_' .. color
              if vim.api.nvim_call_function('hlID', { group }) < 1 then
                vim.api.nvim_command('highlight ' .. group .. ' guifg=#' .. color)
              end
              vim_item.kind = KIND_ICONS.Tailwind
              vim_item.kind_hl_group = group
              return vim_item
            end

            -- 3) Opcional: icono propio para snippets
            if vim_item.kind == "Snippet" then
              vim_item.kind = KIND_ICONS.Snippet
            end
            return vim_item
          end,
        },
      })
    end,
  }
}
