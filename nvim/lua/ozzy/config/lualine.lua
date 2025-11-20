 require('lualine').setup {
   options = {
     icons_enabled = true,
      theme = 'gruvbox',          -- or 'tokyonight', 'catppuccin', etc.
    icons_enabled = true, --component_separators = '|',
     section_separators = { left = '', right = '' },
     component_separators = { left = '', right = '' },
     section_separators = '',
   },
   sections = {
        lualine_a = {
      {
        'mode',
        color = function()
          -- define colors for each mode
          local mode_colors = {
            n = { bg = '#1e1e2e', fg = '#00ffcc' }, -- normal
            i = { bg = '#00ffcc', fg = '#1e1e2e' }, -- insert
            v = { bg = '#f53c3c', fg = '#1e1e2e' }, -- visual
            V = { bg = '#f53c3c', fg = '#1e1e2e' }, -- visual line
            [''] = { bg = '#f53c3c', fg = '#1e1e2e' }, -- visual block
            c = { bg = '#ffcc00', fg = '#1e1e2e' }, -- command
            R = { bg = '#ffcc00', fg = '#1e1e2e' }, -- replace
          }
          local mode = vim.fn.mode()
          return mode_colors[mode] or { bg = '#1e1e2e', fg = '#ffffff' }
        end,
        separator = {right = '' },
        padding = { left = 1, right = 1 },
      },
    },
     lualine_b = { 'branch', 'diff', 'diagnostics' },
     lualine_c = { 'filename'},
     lualine_x = { 'encoding', 'fileformat', 'filetype' },
     lualine_y = { 'progress' },
     lualine_z = { 'location'  }
	 },
 }


