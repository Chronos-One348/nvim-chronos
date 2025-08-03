return {
  {
    '<leader>gp',
    function()
      local Terminal = require("toggleterm.terminal").Terminal
      local branch = vim.fn.system("git rev-parse --abbrev-ref HEAD"):gsub("\n", "")
      local term = Terminal:new({
        cmd = "git push origin " .. branch,
        direction = "float",
        close_on_exit = false,
        hidden = true,
        on_open = function(t)
          vim.cmd("startinsert!")
        end,
      })
      term:toggle()
    end,
    desc = 'Git push origin <branch>',
  },
}
