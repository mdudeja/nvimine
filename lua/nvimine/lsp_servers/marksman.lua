local on_attach = require("nvimine.lsp_servers.mapOverridesOnAttach")("markdown")
local capabilities = require("nvimine.lsp_servers.serverCapabilities")

-- Links/headings completion, go to definition across files, broken-link diagnostics
vim.lsp.config("marksman", {
    cmd = { "marksman", "server" },
    filetypes = { "markdown", "markdown.mdx" },
    root_markers = { ".marksman.toml", ".git" },
    on_attach = on_attach,
    capabilities = capabilities,
})

vim.lsp.enable("marksman")
