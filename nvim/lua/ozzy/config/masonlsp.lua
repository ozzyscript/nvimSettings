-- init mason and mason-lspconfig
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = {
    "solidity_ls",
    "ts_ls",
    "rust_analyzer",
    "gopls",
    "pyright",
  },
  automatic_installation = true,
})

-- basic on_attach for LSP keymaps
local on_attach = function(_, bufnr)
  local opts = { buffer = bufnr, noremap = true, silent = true }

  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
end

-- load servers via lspconfig
local lspconfig = require("lspconfig")

local servers = {
  solidity_ls = {},
  ts_ls = {},
  rust_analyzer = {},
  gopls = {},
  pyright = {},
}

for name, config in pairs(servers) do
  config.on_attach = on_attach
  lspconfig[name].setup(config)
end

