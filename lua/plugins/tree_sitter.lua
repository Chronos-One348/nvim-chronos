return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },
  build = ':TSUpdate',
  event = 'VeryLazy',
  main  = 'nvim-treesitter.configs',
  opts  = require('configs.plugins.treesitter.tree_sitter')
}
