return {
  ensure_installed = {
    'vue',
    'lua',
    'luadoc',
    'bash',
    'html',
    'css',
    'javascript',
    'json',
    'jsonc',
    'jsdoc',
    'typescript',
    'tsx',
    'astro',
    'markdown',
    'markdown_inline',
    'xml',
    'csv',
    'editorconfig',
    'nginx',
    'proto',
  },

  auto_install = true,

  highlight = {
    enable = true
  },

  indent = {
    enable = true
  },

  textobjects = {
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ['af'] = '@function.outer',
        ['if'] = '@function.inner',
        ['ac'] = '@conditional.outer',
        ['ic'] = '@conditional.inner',
        ['al'] = '@loop.outer',
        ['il'] = '@loop.inner',
      },
    },
  },
}
