require("nvchad.configs.lspconfig").defaults()

-- servers installed via :Mason
local servers = { "lua_ls", "html", "cssls", "ts_ls", "eslint", "pyright", "clangd" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
