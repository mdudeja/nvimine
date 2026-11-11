return {
    file_types = { "markdown" },
    -- Render in normal/command/terminal mode; insert mode shows raw text
    render_modes = { "n", "c", "t" },
    -- Show raw markdown on the cursor line
    anti_conceal = { enabled = true },
    -- Checkbox and callout completions via an in-process LSP (picked up by blink.cmp's lsp source)
    completions = { lsp = { enabled = true } },
    heading = { sign = false, width = "block", left_pad = 1, right_pad = 2 },
    code = { sign = false, width = "block", left_pad = 1, right_pad = 2 },
    pipe_table = { preset = "round" },
    -- Needs utftex or latex2text; disabled to avoid missing-tool warnings
    latex = { enabled = false },
}
