local map = vim.keymap.set


-- Quit and Save
map("n", "<leader>w", ":w<cr>")
map("n", "<leader>q", ":q<cr>")

-- Select all
map("n", "<c-a>", "gg<S-v>G")

-- Split window
map("n", "<A-s>", ":split<Return>", opts)
map("n", "<A-v>", ":vsplit<Return>", opts)

-- Move window
map("n", "wh", "<c-w>h")
map("n", "wk", "<c-w>k")
map("n", "wj", "<c-w>j")
map("n", "wl", "<c-w>l")

-- Resize window
map("n", "<A-h>", ":vertical resize -2<CR>", { silent = true })
map("n", "<A-l>", ":vertical resize +2<CR>", { silent = true })
map("n", "<A-k>", ":resize +2<CR>", { silent = true })
map("n", "<A-j>", ":resize -2<CR>", { silent = true })

-- Reindentar bloque y mantener seleccion
map("v", ">", ">gv", { desc = "Indentar y mantener selección" })
map("v", "<", "<gv", { desc = "Des-indentar y mantener selección" })
