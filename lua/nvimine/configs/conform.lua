return {
    formatters_by_ft = {
        lua = { "stylua" },
        css = { "prettierd", "prettier", stop_after_first = true },
        html = { "prettierd", "prettier", stop_after_first = true },
        typescript = { "prettierd", "prettier", stop_after_first = true },
        typescriptreact = { "prettierd", "prettier", stop_after_first = true },
        javascript = { "prettierd", "prettier", stop_after_first = true },
        javascriptreact = { "prettierd", "prettier", stop_after_first = true },
        json = { "prettierd", "prettier", stop_after_first = true },
        yaml = { "prettierd", "prettier", stop_after_first = true },
        -- Prettier formats, then markdownlint fixes what it can (the rest shows as nvim-lint diagnostics)
        markdown = { "prettierd", "markdownlint-cli2" },
        python = { "ruff", "black", stop_after_first = true },
        rust = { "rustfmt", "black", stop_after_first = true },
        go = { "goimports", "gofumpt", stop_after_first = false },
    },
    format_on_save = {
        timeout_ms = 2000,
        lsp_format = "fallback"
    },
    formatters = {
        rustfmt = {
            command = "rustfmt",
            args = { "--emit=stdout" },
            stdin = true,
        },
    }
}
