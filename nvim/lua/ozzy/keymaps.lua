
-- Set leader key to Shift (Note: Shift by itself is not a key, so we simulate it with another combo like Shift+Space)
-- You can use <S-Space> if your terminal supports it; otherwise, stick with something realistic
-- Example fallback to comma if Shift leader is not feasible
-- Set leader key
vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"

----------------------------------------------------------
-- BASIC KEYBINDINGS
----------------------------------------------------------

-- Save file
-- Normal mode: Ctrl + o
-- Insert mode: Ctrl + o
vim.keymap.set('n', 'SS', ':w<CR>', { noremap = true, silent = true })
vim.keymap.set('i', 'SS', '<Esc>:w<CR>', { noremap = true, silent = true })

-- Quit Neovim
-- Normal mode: Ctrl + x
-- Insert mode: Ctrl + x
vim.keymap.set('n', '<C-x>', ':q<CR>', { noremap = true, silent = true })
vim.keymap.set('i', '<C-x>', '<Esc>:q<CR>', { noremap = true, silent = true })

----------------------------------------------------------
-- FILE EXPLORER (NvimTree)
----------------------------------------------------------

-- Toggle file explorer: <leader>w
vim.keymap.set("n", "<leader>w", ":NvimTreeToggle<CR>", { noremap = true, silent = true, desc = "Toggle file explorer" })

-- Focus file explorer window: <leader>q
vim.keymap.set('n', '<leader>q', '<C-w>h', { desc = "Focus file tree", silent = true })

-- Focus text editor window: <leader>e
vim.keymap.set('n', '<leader>e', '<C-w>l', { desc = "Focus text editor", silent = true })

----------------------------------------------------------
-- TELESCOPE FUZZY FINDER
----------------------------------------------------------

-- Find files: <leader>ff
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find Files" })

-- Live Grep search: <leader>fg
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live Grep" })

-- List open buffers: <leader>fb
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find Buffers" })

-- Help tags: <leader>fh
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help Tags" })

----------------------------------------------------------
-- COMMENTING (Comment.nvim)
----------------------------------------------------------

-- Toggle line comment in Normal mode: gcc
vim.keymap.set("n", "fg", function()
  require("Comment.api").toggle.linewise.current()
end, { desc = "Toggle comment line" })

-- Toggle comment in Visual mode: gc
vim.keymap.set("v", "gc", function()
  require("Comment.api").toggle.linewise(vim.fn.visualmode())
end, { desc = "Toggle comment selection" })

----------------------------------------------------------
-- CUSTOM KEY MAPS FOR THE USER 
----------------------------------------------------------

-- find and rename word across file
vim.keymap.set('n', '<leader>n', vim.lsp.buf.rename, { desc = "LSP Rename" })

-- save and exit insert mode
vim.keymap.set("i", ";;", "<Esc>:w<CR>", {noremap = true, silent = true})

-- save while in normal mode
vim.keymap.set("n", ";;", ":w<CR>", {noremap = true, silent = true})

-- exit visual mode
vim.keymap.set("v", ";;", "<Esc>", {noremap = true, silent = true})

-- Show diagnostic
vim.keymap.set("n", "<<", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

----------------------------------------------------------
-- TIP: You can use <leader>/ instead if preferred
-- vim.keymap.set("n", "<leader>/", ...)
-- vim.keymap.set("v", "<leader>/", ...)
----------------------------------------------------------



