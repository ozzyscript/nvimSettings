-- this fiel will handel config related 
-- to programming languages

-- LSP config

-- General 
local lspconfig = require("lspconfig")
local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Python
lspconfig.pyright.setup({
    capabilities = capabilities
})


