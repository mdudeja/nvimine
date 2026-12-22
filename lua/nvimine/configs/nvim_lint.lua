return {
  -- Names are nvim-lint linter names; mason-tool-installer maps them to Mason packages
  -- JS/TS is linted by the eslint LSP server (lsp_servers/eslint.lua)
  -- Go, Rust and Lua are linted by their LSP servers too: gopls (staticcheck), rust-analyzer (clippy), lua_ls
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
