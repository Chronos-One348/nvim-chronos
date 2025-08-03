return {
  {
    'mason-org/mason.nvim',
    opts = require('configs.plugins.mason.mason')
  },

  {
    'mason-org/mason-lspconfig.nvim',
    opts = require('configs.plugins.mason.mason_lsp'),
    dependencies = {'mason-org/mason.nvim'}
  }
}
