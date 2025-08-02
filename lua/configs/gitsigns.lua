return {
  signs = {
    add          = { text = '▎' },
    change       = { text = '▎' },
    delete       = { text = ' ' },
    topdelete    = { text = '▔' },
    changedelete = { text = '▎' },
    untracked    = { text = '▎' },
  },
  numhl = true,
  max_file_length = 10000, -- No se activa en archivos muy grandes

  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navegación
    map('n', ']h', function() gs.next_hunk() end, { desc = "Git: Siguiente Hunk" })
    map('n', '[h', function() gs.prev_hunk() end, { desc = "Git: Hunk Anterior" })

    -- Acciones
    map('n', '<leader>hp', gs.preview_hunk, { desc = "Git: Previsualizar Hunk" })
    map('n', '<leader>hs', gs.stage_hunk, { desc = "Git: Staging Hunk" })
    map('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Git: Staging Hunk (Visual)" })
    map('n', '<leader>hr', gs.reset_hunk, { desc = "Git: Resetear Hunk" })
    map('n', '<leader>hu', gs.undo_stage_hunk, { desc = "Git: Deshacer Staging del Hunk" })
  end,
}
