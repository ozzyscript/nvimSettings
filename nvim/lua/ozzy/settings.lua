--------------------------------------------------
-- this file will include config related to settings 
--------------------------------------------------

-- Show absolute line numbers on the left
vim.opt.number = true

-- Show relative line numbers (relative to the cursor)
vim.opt.relativenumber = true

-- A tab character will be displayed as 4 spaces
vim.opt.tabstop = 4

-- Number of spaces to use for each step of (auto)indent
vim.opt.shiftwidth = 4

-- Convert tabs to spaces when pressing Tab
vim.opt.expandtab = true

-- Enable smart indentation (especially useful for coding)
vim.opt.smartindent = true

-- Enable true color support in the terminal (for better themes)
vim.opt.termguicolors = true

-- Enable cursour line highlite
vim.opt.cursorline = true

-- Disable/Enable Current mode
vim.opt.showmode = false

-- Enable spell checker 
vim.opt.spell = true
vim.opt.spelllang = { "en_us","de","ru" }  -- You can add more: "ar", "fr", etc.

-- Enable transparent background
vim.cmd("hi Normal guibg=NONE ctermbg=NONE")
vim.cmd("hi NonText guibg=NONE ctermbg=NONE")
vim.cmd("hi SignColumn guibg=NONE ctermbg=NONE")
vim.cmd("hi VertSplit guibg=NONE ctermbg=NONE")
vim.cmd("hi StatusLine guibg=NONE ctermbg=NONE")
vim.cmd("hi StatusLineNC guibg=NONE ctermbg=NONE")
vim.cmd("hi TabLine guibg=NONE ctermbg=NONE")
vim.cmd("hi TabLineFill guibg=NONE ctermbg=NONE")
vim.cmd("hi TabLineSel guibg=NONE ctermbg=NONE")
vim.cmd("hi Pmenu guibg=NONE ctermbg=NONE")




-- Change NonText color (e.g., ~ symbol on empty lines)
vim.cmd("hi NonText guifg=#ab4a05")  -- ~ symbol color (red)

-- set a font
vim.opt.guifont = "FiraCode Nerd Font Mono Medium:h12"

-- activate true color
vim.opt.termguicolors = true

-- set cursor color
vim.opt.guicursor = "n-v-c:block-Cursor/ICursor,i-ci:ver25-Cursor-blinkwait700-blinkon400-blinkoff250"


-- set my theme

local function set_atheme()
    -- Clear existing highlights
    vim.cmd("highlight clear")
    vim.cmd("syntax reset")

    -- naming the theme
    vim.g.colors_name = "atheme"

    -- set highlights groups
    vim.api.nvim_set_hl(0, "Normal", {fg = "#FFFFFF", bg = "NONE"})
    vim.api.nvim_set_hl(0, "Comment", { fg = "#2DC4D7", italic = true })
    vim.api.nvim_set_hl(0, "Constant", { fg = "#d19a66" })
    vim.api.nvim_set_hl(0, "String", { fg = "#7CB342" })
    vim.api.nvim_set_hl(0, "Function", { fg = "#FDB304" })

    -- Line number colors
    vim.api.nvim_set_hl(0, "LineNr", { fg = "#2DC4D7" }) -- Normal line number (gray)
    vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#db0000" })  -- Current line number (red)

    -- var/func and other names 
    vim.api.nvim_set_hl(0, "Identifier", { fg = "#e06c75" })
    
    -- language keywords
    vim.api.nvim_set_hl(0, "Statement", { fg = "#c678dd" })

    -- set Cursor color
    vim.api.nvim_set_hl(0, "Cursor", { fg = "#c678dd", bg = "#db0000" })

    vim.api.nvim_set_hl(0, "ICursor", { fg = "#c678dd" , bg = "#db0000"})
end


set_atheme()
