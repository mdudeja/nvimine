return {
    keymaps = {
        -- K is mapped per buffer on LSP attach (mapOverridesOnAttach), which
        -- calls this plugin's hover when vtsls is attached
        hover = false,
        expand = "+",
        collapse = "-",
        close = { "q", "<Esc>" },
    },
    float = {
        border = "rounded",
        max_width = math.floor(vim.o.columns * 0.7),
        max_height = math.floor(vim.o.lines * 0.6),
    },
}
