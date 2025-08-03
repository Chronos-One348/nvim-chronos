return function()
  local text = 'Rendirse jamas'
  vim.api.nvim_buf_set_lines(0,-1,-1,true,{text})
end
