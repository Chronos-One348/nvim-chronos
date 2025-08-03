return {
  'tpope/vim-fugitive',
  cmd = {"G", "Git"},
  dependencies = {
    {
      "akinsho/toggleterm.nvim",
      config = true,
    },
  },
  keys = require('configs.plugins.fugitive.fugitive_keys')
}
