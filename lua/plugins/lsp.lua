return {
  'neovim/nvim-lspconfig',
  version = false,
  dependencies = {
    'mason-org/mason.nvim',
    'folke/lazydev.nvim'
  },

  config = function()
    require 'configs.plugins.lsp.lsp'
  end,
}
