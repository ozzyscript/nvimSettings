-- main entry point file that will link all 
-- the .lua files for better organization 

--/home/ozzy/.config/nvim/ozzy/init.lua 
require("ozzy.plugins")
require("ozzy.keymaps")
require("ozzy.config.langs_config")
require("ozzy.config.completion")
require("ozzy.config.nvimtree")
require("ozzy.config.telescope")
require("ozzy.config.lualine")
require("ozzy.config.comment")
require("ozzy.config.masonlsp")
require("ozzy.config.treesitter")
require("ozzy.settings")
