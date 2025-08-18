local o = vim.o
local v = vim.opt


vim.g.mapleader = ' '

v.showmode = false

o.number = true
o.relativenumber = true
o.cursorline = true
o.cursorlineopt = 'line'
o.colorcolumn = '85'
o.scrolloff = 10

o.title = true
o.autoindent = true
o.smartindent = true
o.hlsearch = true
o.backup = false
o.showcmd = false
o.cmdheight = 1
o.laststatus = 3
o.expandtab = true
o.scrolloff = 10
o.inccommand = "split"
o.ignorecase = true -- Case insensitive searching UNLESS /C or capital in search
o.smarttab = true
o.breakindent = true
o.shiftwidth = 2
o.tabstop = 2
o.splitbelow = true -- Put new windows below current
o.splitright = true -- Put new windows right of current
o.splitkeep = "cursor"
o.mouse = "a"
o.termguicolors = true
o.smartcase = true -- Se vuelve sensible a mayúsculas si tu búsqueda contiene una.
o.signcolumn = "yes" -- Mantiene la columna de signos siempre presente, evitando saltos.
o.undofile = true

v.clipboard = 'unnamedplus'
