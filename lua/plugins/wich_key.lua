return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    icons = {
      rules = {
        { plugin = "nvim-dap-ui", icon = " ", color = "green" },
        { pattern = "obsidian", icon = " ", color = "blue" },
        { pattern = "avante", icon = " ", color = "green" },
      },
    }
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
