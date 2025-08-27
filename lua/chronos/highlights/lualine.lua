-- ~/.config/nvim/lua/chronos/highlights/lualine.lua
local colors = require("chronos.colors").current

local M = {}

function M.apply()
  local ok, lualine = pcall(require, "lualine")
  if not ok then return end

  -- helpers ---------------------------------------------------------------
  local pill = { left = "", right = "" }

  local function gap(n)
    n = n or 1
    return { function() return string.rep(" ", n) end,
      padding = 0, separator = "", color = { bg = "NONE", fg = "NONE" }, draw_empty = true,
    }
  end

  local function winwide(min) return function() return vim.fn.winwidth(0) >= (min or 100) end end

  local function lsp_names()
    local names = {}
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do names[#names+1] = c.name end
    return (#names == 0) and "LSP ∅" or ("LSP → " .. table.concat(names, ", "))
  end

  local function search_pill()
    if vim.v.hlsearch == 0 then return "" end
    local sc = vim.fn.searchcount({ recompute = 1, maxcount = 9999 })
    if not sc or sc.total == 0 then return "" end
    return (" %d/%d"):format(sc.current or 0, sc.total or 0)
  end

  local function recording()
    local reg = vim.fn.reg_recording()
    return (reg ~= "") and ("● REC @" .. reg) or ""
  end

  -- fallbacks de color para diff/diag/LSP --------------------------------
  local L = {
    bg = colors.lualine.bg or "NONE",
    fg = colors.lualine.fg or "#d0d0d0",
    inactive_fg = colors.lualine.inactive_fg or "#808080",

    -- pills base
    mode_bg     = colors.lualine.bgMode     or colors.lualine.mode     or "#6aa2f7",
    file_bg     = colors.lualine.bgFilename or colors.lualine.bg       or "#2b2f3a",
    branch_bg   = colors.lualine.bgBranch   or colors.lualine.bg       or "#313543",

    filename_fg = colors.lualine.filename or "#e5c07b",
    branch_fg   = colors.lualine.branch   or "#a6accd",

    -- diagnostics
    err_fg  = colors.lualine.error   or "#e06c75",
    warn_fg = colors.lualine.warn    or "#e5c07b",
    info_bg = colors.lualine.bgInfo  or "#163142",
    info_fg = colors.lualine.info    or "#61afef",
    hint_bg = colors.lualine.bgHint  or "#1b2f22",
    hint_fg = colors.lualine.hint    or "#98c379",

    -- diff
    add_fg  = colors.lualine.diffAdd   or "#98c379",
    mod_fg  = colors.lualine.diffMod   or "#e5c07b",
    rem_fg  = colors.lualine.diffRem   or "#e06c75",

    -- right
    lsp_bg = colors.lualine.bgLsp or colors.lualine.bg or "#2f3240",
    lsp_fg = colors.lualine.lsp or colors.lualine.fg or "#c0caf5",
    loc_fg = colors.lualine.location or "#a6accd",
    prg_fg = colors.lualine.progress or "#a6accd",
    ft_fg  = colors.lualine.filetype or "#c0caf5",
  }

  lualine.setup({
    options = {
      globalstatus = true,                 -- barra única (se ve más “IDE”)
      always_divide_middle = true,
      disabled_filetypes = {
        statusline = { "alpha", "dashboard", "lazy", "mason", "TelescopePrompt", "NvimTree", "neo-tree",
                       "undotree", "dapui_scopes", "dapui_breakpoints", "dapui_stacks", "dapui_watches",
                       "help", "lspinfo", "toggleterm" },
      },
      component_separators = { left = "", right = "" },
      section_separators   = { left = "", right = "" }, -- sin barras ni espacios fantasma
      theme = {
        normal = {
          a = { bg = L.bg, fg = L.fg, gui = "bold" },
          b = { bg = L.bg, fg = L.fg },
          c = { bg = L.bg, fg = L.fg },
        },
        inactive = {
          a = { bg = L.bg, fg = L.inactive_fg },
          b = { bg = L.bg, fg = L.inactive_fg },
          c = { bg = L.bg, fg = L.inactive_fg },
        },
      },
      refresh = { statusline = 50 },
    },

    sections = {
      -- IZQUIERDA ---------------------------------------------------------
      lualine_a = {
        {
          "mode",
          color = { fg = colors.lualine.mode, bg = L.mode_bg, gui = "bold" },
          separator = pill, padding = { left = 1, right = 1 },
        },
      },

      lualine_b = {
        {
          "filename",
          path = 1,                     -- 0 name | 1 relative | 2 absolute | 3 smart
          newfile_status = false,
          symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]" },
          shorting_target = 40,
          color = { fg = L.filename_fg, bg = L.file_bg },
          separator = pill, padding = { left = 1, right = 1 },
        },
      },

      lualine_c = {
        {
          "branch", icon = "",
          cond = winwide(70),
          color = { fg = L.branch_fg },
        },

        {
          "diff",
          cond = winwide(80),
          symbols = { added = " ", modified = " ", removed = " " },
          colored = true,
          diff_color = {
            added    = { fg = L.add_fg },
            modified = { fg = L.mod_fg },
            removed  = { fg = L.rem_fg },
          },
        },
      },

      -- DERECHA -----------------------------------------------------------
      lualine_x = {
        -- DIAGNÓSTICOS en pills por severidad (solo si hay)
        {
          function()
            local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
            return n > 0 and (" " .. n) or ""
          end,
          cond = function() return #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR }) > 0 end,
          color = { fg = L.err_fg, gui = "bold" },
        },

        {
          function()
            local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
            return n > 0 and (" " .. n) or ""
          end,
          cond = function() return #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN }) > 0 end,
          color = { fg = L.warn_fg, gui = "bold" },
        },

        {
          function()
            local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO })
            return n > 0 and (" " .. n) or ""
          end,
          cond = function() return #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO }) > 0 end,
          color = { fg = L.info_fg, gui = "bold" },
        },

        {
          function()
            local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })
            return n > 0 and (" " .. n) or ""
          end,
          cond = function() return #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT }) > 0 end,
          color = { fg = L.hint_fg, gui = "bold" },
        },

        {
          recording,
          cond = function() return recording() ~= "" end,
          color = { fg = L.rem_fg, gui = "bold" },
        },

        -- search count
        {
          search_pill,
          cond = function() return search_pill() ~= "" end,
          color = { fg = L.info_fg },
        },

        -- LSP
        -- {
        --   lsp_names,
        --   cond = winwide(90),
        --   color = { bg = L.lsp_bg, fg = L.lsp_fg },
        -- },
      },
      lualine_y = {},
      lualine_z = {},
    },
  })
end

return M
