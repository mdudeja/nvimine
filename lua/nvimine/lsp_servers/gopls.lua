local on_attach = require("nvimine.lsp_servers.mapOverridesOnAttach")("go")
local capabilities = require("nvimine.lsp_servers.serverCapabilities")

vim.lsp.config("gopls", {
    cmd = { "gopls" },
    filetypes = { "go", "gomod" },
    capabilities = capabilities,
    settings = {
        gopls = {
            staticcheck = true,
            gofumpt = true,
            usePlaceholders = true,
            hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
            },
        },
    },
    on_attach = on_attach,
})

vim.lsp.enable("gopls")
