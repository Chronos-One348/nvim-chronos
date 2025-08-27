local map = vim.keymap.set


-- Quit and Save
map("n", "<leader>w", ":w<cr>")
map("n", "<leader>q", ":q<cr>")

-- Split window
map("n", "<A-s>", ":split<Return>", opts)
map("n", "<A-v>", ":vsplit<Return>", opts)

-- Move window
map("n", "<c-h>", "<c-w>h")
map("n", "<c-k>", "<c-w>k")
map("n", "<c-j>", "<c-w>j")
map("n", "<c-l>", "<c-w>l")

-- Reindentar bloque y mantener seleccion
map("v", ">", ">gv", { desc = "Indentar y mantener selección" })
map("v", "<", "<gv", { desc = "Des-indentar y mantener selección" })

-- Scroll medio página abajo/arriba con Ctrl+j / Ctrl+k
vim.keymap.set("n", "<A-j>", "7j", { silent = true, desc = "Scroll down 10 lines" })
vim.keymap.set("n", "<A-k>", "7k", { silent = true, desc = "Scroll up 10 lines" })
vim.keymap.set("n", "<A-h>", "<c-e>", { silent = true, desc = "Scroll down" })
vim.keymap.set("n", "<A-l>", "<c-y>", { silent = true, desc = "Scroll up" })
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
