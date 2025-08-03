return {
  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    config = function()
      require("lspsaga").setup({
        ui = {
          border = "rounded",
          title = true,
          winblend = 10,
        },
        definition = {
          edit = "<CR>",
          vsplit = "v",
          split = "s",
          tabe = "t",
          quit = "q",
          close = "<Esc>",
        },
        symbol_in_winbar = {
          enable = false
        },
        lightbulb = {
          enable = false,
          sign = false,
          virtual_text = false,
        },
      })

      -- Keymaps
      vim.keymap.set("n", "gp", "<cmd>Lspsaga peek_definition<CR>", { desc = "Peek Definition" })
    end,
  }
}
