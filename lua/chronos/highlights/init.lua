local M = {}


function M.apply()
  require("chronos.highlights.general").apply()
  require("chronos.highlights.telescope").apply()
  require("chronos.highlights.lualine").apply()
  require("chronos.highlights.cmp").apply()
  require("chronos.highlights.lsp").apply()
  require("chronos.highlights.lazy").apply()
  require("chronos.highlights.mason").apply()
  require("chronos.highlights.themery").apply()
end

return M
