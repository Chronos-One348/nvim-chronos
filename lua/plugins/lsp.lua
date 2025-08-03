return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'mason-org/mason.nvim',
    'folke/lazydev.nvim'
  },

  config = function()
    require 'configs.plugins.lsp.lsp'
  end,
}
