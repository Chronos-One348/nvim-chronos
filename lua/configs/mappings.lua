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

-- Scroll medio página abajo/arriba con Ctrl+j / Ctrl+k
vim.keymap.set("n", "<C-j>", "<C-d>", { silent = true, desc = "Scroll down half page" })
vim.keymap.set("n", "<C-k>", "<C-u>", { silent = true, desc = "Scroll up half page" })
vim.keymap.set('n', '<Esc>', '<Esc><cmd>nohlsearch<CR>', { silent = true })

vim.keymap.set("n", "gl", function()
  local jumplist = vim.fn.getjumplist()[1] -- [1] es la lista de saltos
  local curr = vim.api.nvim_get_current_buf()

  -- Buscar el primer buffer distinto al actual
  for i = #jumplist, 1, -1 do
    local buf = jumplist[i] and jumplist[i].bufnr
    if buf and buf ~= curr and vim.api.nvim_buf_is_valid(buf) then
      vim.api.nvim_buf_delete(buf, { force = false }) -- cambia a true si quieres forzar
      return
    end
  end

  vim.notify("No se encontró buffer anterior", vim.log.levels.INFO)
end, { desc = "Close buffer Prev" })
