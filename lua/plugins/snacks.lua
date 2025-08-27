return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    dashboard = require('configs.plugins.snacks.dashboard'),
    explorer = { enabled = true },
    indent = { enabled = false },
    input = { enabled = true },
    image = { enabled = false },
    picker = { enabled = false },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = false },
    toggle = { enabled = true },
    words = { enabled = true },
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end
        vim.print = _G.dd

        Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
        Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
        Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
        Snacks.toggle.diagnostics():map("<leader>ud")
        Snacks.toggle.line_number():map("<leader>ul")
        Snacks.toggle
          .option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 })
          :map("<leader>uc")
        Snacks.toggle.treesitter():map("<leader>uT")
        Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
        Snacks.toggle.inlay_hints():map("<leader>uh")
        Snacks.toggle.indent():map("<leader>ug")
        Snacks.toggle.dim():map("<leader>uD")
        Snacks.toggle.zen():map("<leader>uz")

        local map = function(keys, func, desc, modes)
          vim.keymap.set(modes or { "n" }, keys, func, { desc = desc })
        end

        -- GIT
        map("<leader>gB", function() Snacks.gitbrowse() end, "Git Browse", {"n", "v"})
        map("<leader>gb", function() Snacks.git.blame_line() end, "Git Blame Line", {"n", "v"})
        map("<leader>gf", function() Snacks.lazygit.log_file() end, "Lazygit Current File History")
        map("<leader>gg", function() Snacks.lazygit() end, "Lazygit")
        map("<leader>gl", function() Snacks.lazygit.log() end, "Lazygit Log (cwd)")

        -- Notifications
        map("<leader>nn", function() Snacks.notifier.show_history() end, "Notification history")
      end,
    })
  end,
}
