return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "TodoTelescope", "TodoQuickFix", "TodoLocList", "TodoTrouble" },
    keys = {
      vim.keymap.set("n", "<leader>st", "<cmd>TodoTelescope<CR>", { desc = "Buscar TODOs con Telescope" })
    },
    config = function()
      require("todo-comments").setup({
        search = {
          command = "rg",
          args = {
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--glob=!node_modules",    -- excluye carpetas comunes
            "--glob=!dist",
            "--glob=!build",
            "--glob=!vendor",
            "--max-depth=5",           -- 🔥 muy importante: no escanea más allá de cierta profundidad
          },
          pattern = [[\b(KEYWORDS):]], -- busca TODO:, FIXME:, etc.
        },
      })
    end,
  },
}
