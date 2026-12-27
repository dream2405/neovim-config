local function gh(repo)
  return "https://github.com/" .. repo
end

vim.pack.add({
  gh("folke/tokyonight.nvim"),
  gh("folke/snacks.nvim"),
  gh("nvim-mini/mini.icons"),
  gh("nvim-mini/mini.pairs"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("akinsho/bufferline.nvim"),
  gh("nvim-lualine/lualine.nvim"),
  gh("neovim/nvim-lspconfig"),
  gh("mason-org/mason.nvim"),
  gh("mason-org/mason-lspconfig.nvim"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
})
