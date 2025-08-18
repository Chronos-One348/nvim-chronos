return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
      "nvim-telescope/telescope-file-browser.nvim",
      "nvim-telescope/telescope-ui-select.nvim",  -- <- UI de vim.select en Telescope
      "ziontee113/icon-picker.nvim",              -- <- Picker de iconos (Nerd/Emoji)
      "nvim-lua/plenary.nvim",
      { "nvim-tree/nvim-web-devicons" },
    },
    config = function(_, opts)
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      local fb_actions = require("telescope").extensions.file_browser.actions

      -- Config base
      opts.defaults = vim.tbl_deep_extend("force", opts.defaults or {}, {
        wrap_results = true,
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top" },
        sorting_strategy = "ascending",
        winblend = 0,
        file_ignore_patterns = {
          "node_modules/",
          "%.git/",
          "dist/",
          "build/",
          "%.cache/",
          "%.next/",
          "__pycache__/",
          "%.lock",
          "%.env",
        },
        mappings = {
          n = {
            ["<C-d>"] = actions.delete_buffer + actions.move_to_top,
            ["q"] = actions.close,
          },
          i = {
            ["<C-d>"] = actions.delete_buffer,
          },
        },
      })

      opts.pickers = {
        diagnostics = {
          theme = "ivy",
          initial_mode = "normal",
          layout_config = { preview_cutoff = 9999 },
        },
        buffers = {
          sort_lastused = true,
          ignore_current_buffer = false,
        },
      }

      opts.extensions = {
        file_browser = {
          theme = "dropdown",
          hijack_netrw = true,
          mappings = {
            n = {
              ["N"] = fb_actions.create,
              ["h"] = fb_actions.goto_parent_dir,
              ["/"] = function() vim.cmd("startinsert") end,
              ["<C-u>"] = function(bufnr)
                for _ = 1, 10 do actions.move_selection_previous(bufnr) end
              end,
              ["<C-d>"] = function(bufnr)
                for _ = 1, 10 do actions.move_selection_next(bufnr) end
              end,
              ["<PageUp>"] = actions.preview_scrolling_up,
              ["<PageDown>"] = actions.preview_scrolling_down,
            },
          },
        },
        ["ui-select"] = require("telescope.themes").get_dropdown({}), -- renderiza ui.select
      }

      telescope.setup(opts)
      telescope.load_extension("fzf")
      telescope.load_extension("file_browser")
      telescope.load_extension("ui-select") -- <- importante

      require("nvim-web-devicons").set_icon {
        css = {
          icon = "", -- o el que quieras
          color = "#563d7c",
          cterm_color = "61",
          name = "Css"
        },
        ["module.css"] = {
          icon = "", -- mismo o diferente
          color = "#563d7c",
          cterm_color = "61",
          name = "CssModule"
        },
      }

      -- icon-picker (para iconos Nerd/Emoji, usa vim.ui.select => ahora telescope)
      require("icon-picker").setup({
        disable_legacy_commands = true,
        -- icon_sets = { "nerd_font" }, -- descomenta si quieres solo Nerd Font por defecto
      })
    end,

    keys = {
      {
        "<leader>fP",
        function()
          require("telescope.builtin").find_files({
            cwd = require("lazy.core.config").options.root,
          })
        end,
        desc = "Find Plugin File",
      },
      {
        ";F",
        function()
          require("telescope.builtin").find_files({
            hidden = true,
            no_ignore = true,
            file_ignore_patterns = {
              "node_modules/",
              "dist/",
              "build/",
              "%.cache/",
              "%.next/",
              "__pycache__/",
              "%.lock",
            },
          })
        end,
        desc = "Find all files (including .env, dotfiles, etc.)",
      },
      {
        ";f",
        function()
          require("telescope.builtin").find_files({
            no_ignore = false,
            hidden = true,
          })
        end,
        desc = "Find files (including hidden)",
      },
      {
        ";r",
        function()
          require("telescope.builtin").live_grep({
            additional_args = { "--hidden" },
          })
        end,
        desc = "Live Grep (including hidden)",
      },
      {
        ";;",
        function() require("telescope.builtin").buffers({
        file_ignore_patterns = {
          "node_modules/",
          "%.git/",
          "dist/",
          "build/",
          "%.cache/",
          "%.next/",
          "__pycache__/",
          "%.lock",
        },
        }) end,
        desc = "List and Manage Buffers",
      },
      {
        ";T",
        function() require("telescope.builtin").help_tags() end,
        desc = "Help Tags",
      },
      {
        ";b",
        function() require("telescope.builtin").resume() end,
        desc = "Resume previous picker",
      },
      {
        ";e",
        function() require("telescope.builtin").diagnostics() end,
        desc = "Show Diagnostics",
      },
      {
        ";d",
        function() require("telescope.builtin").treesitter() end,
        desc = "List Symbols (Treesitter)",
      },
      {
        ";c",
        function() require("telescope.builtin").lsp_incoming_calls() end,
        desc = "LSP Incoming Calls",
      },
      {
        ";s",
        function()
          local telescope = require("telescope")
          local function telescope_buffer_dir() return vim.fn.expand("%:p:h") end
          telescope.extensions.file_browser.file_browser({
            path = "%:p:h",
            cwd = telescope_buffer_dir(),
            respect_gitignore = false,
            grouped = true,
            previewer = false,
            initial_mode = "normal",
            layout_config = { height = 40 },
            hidden = true,
            no_ignore = true,
            file_ignore_patterns = {
              "node_modules/",
              "dist/",
              "build/",
              "%.cache/",
              "%.next/",
              "__pycache__/",
              "%.lock",
            },
          })
        end,
        desc = "Open File Browser",
      },

      -- NUEVOS: pickers de iconos
      {
        ";i",
        function()
          vim.cmd("IconPickerNormal")
        end,
        desc = "Icon Picker (Nerd/Emoji)",
      },

      -- Solo Nerd Font (usa el comando específico del plugin)
      {
        ";I",
        function() vim.cmd("IconPickerNormal nerd_font") end,
        desc = "Icon Picker (Nerd only)",
      },
      {
        ";t",
        function()
          local lazy = require("lazy")
          local Config = require("lazy.core.config")

          -- cargar solo si existen en la spec (evita el "not found")
          if Config.plugins["telescope.nvim"] then
            lazy.load({ plugins = { "telescope.nvim" } })
          end
          if Config.plugins["todo-comments.nvim"] then
            lazy.load({ plugins = { "todo-comments.nvim" } })
          end

          -- usa el comando nativo (no necesita extensión)
          if pcall(vim.cmd, "TodoTelescope") then
            return
          end

          -- fallback: extensión de telescope si la usas
          local ok, telescope = pcall(require, "telescope")
          if ok then
            pcall(telescope.load_extension, "todo-comments")
            local ext = telescope.extensions and telescope.extensions["todo-comments"]
            if ext and ext.todo then
              return ext.todo()
            end
          end

          -- último recurso: sin telescope
          vim.cmd("TodoQuickFix")
        end,
        desc = "Todos (proyecto)",
      },
    },
  },
}
