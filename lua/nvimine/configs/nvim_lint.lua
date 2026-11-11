return {
  -- Names double as Mason package names (installed by mason-tool-installer)
  -- JS/TS is linted by the eslint LSP server (lsp_servers/eslint.lua)
  linters_by_ft = {
    python = { "ruff" },
    sh = { "shellcheck" },
    bash = { "shellcheck" },
    dockerfile = { "hadolint" },
    markdown = { "markdownlint-cli2" },
  },
  -- A linter only runs when its condition passes for the buffer
  conditions = {},
  events = { "BufWritePost", "BufReadPost", "InsertLeave" },
  debounce_ms = 100,
}
