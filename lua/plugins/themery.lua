return {
  "zaldih/themery.nvim",
  lazy = false,
  priority = 999,
  keys = {
    { "<leader>th", "<cmd>Themery<CR>", desc = "Open Themery" },
  },
  config = function()
    require('configs.plugins.themery.themery')
  end
}
