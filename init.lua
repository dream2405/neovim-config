vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.keymaps")

require("plugins")
require("plugins.tokyonight")
require("plugins.mini")
require("plugins.snacks")
require("plugins.bufferline")
require("plugins.lualine")
require("plugins.lsp")
require("plugins.treesitter")
