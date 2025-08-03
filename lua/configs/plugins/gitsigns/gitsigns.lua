return {
  signs = {
    add          = { text = '▎' },
    change       = { text = '▎' },
    delete       = { text = ' ' },
    topdelete    = { text = '▔' },
    changedelete = { text = '▎' },
    untracked    = { text = '▎' },
  },
  numhl = false,      -- ⛔️ antes true: quitamos color en números
  linehl = false,     -- ⛔️ por si acaso (fondo de línea)
  signcolumn = true,  -- ✅ deja solo los signos en el gutter
  max_file_length = 10000,

  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns
    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      vim.keymap.set(mode, l, r, opts)
    end

    -- Navegación
    map('n', ']h', function() gs.next_hunk() end, { desc = "Git: Next Hunk" })
    map('n', '[h', function() gs.prev_hunk() end, { desc = "Git: Prev Hunk" })

    -- Acciones
    map('n', '<leader>hp', gs.preview_hunk, { desc = "Git: Preview Hunk" })
    map('n', '<leader>hs', gs.stage_hunk, { desc = "Git: Staging Hunk" })
    map('v', '<leader>hs', function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, { desc = "Git: Staging Hunk (Visual)" })
    map('n', '<leader>hr', gs.reset_hunk, { desc = "Git: Reset Hunk" })
    map('n', '<leader>hu', gs.undo_stage_hunk, { desc = "Git: Undo Staging from of Hunk" })
  end,
}
