-- this file will handle anything related 
-- to the plugins
-- Ensure lazy.nvim is installed and in runtime path
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)


-- Load lazy.nvim
require("lazy").setup({
    { "neovim/nvim-lspconfig" },
   { "hrsh7th/nvim-cmp" },
    { "hrsh7th/cmp-nvim-lsp" },
    { "L3MON4D3/LuaSnip" },
    { "saadparwaiz1/cmp_luasnip" },
    { "windwp/nvim-autopairs" },

    --File Explorer 
    { "nvim-tree/nvim-tree.lua", dependencies = { "nvim-tree/nvim-web-devicons" } },
    
    -- Fuzzy finder
    { "nvim-telescope/telescope.nvim", tag = "0.1.6", dependencies = { "nvim-lua/plenary.nvim" } },

    -- Status line
    { "nvim-lualine/lualine.nvim" },
    
     
    -- Comments
    { "numToStr/Comment.nvim", lazy = false },

    -- LSP for programming lnags (formatting , auto completion ...)
    {
        "williamboman/mason.nvim",
  build = ":MasonUpdate",
  config = true,
    },
    {
        "williamboman/mason-lspconfig.nvim",
  dependencies = { "williamboman/mason.nvim" },
  config = true,
    },
    {
        "neovim/nvim-lspconfig",
    },
    
    -- treesettr for better code formatting 
    {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("ozzy.config.treesitter")

  end,
},
    -- text object support for treesitter 
    {
  "nvim-treesitter/nvim-treesitter-textobjects",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
}


})

