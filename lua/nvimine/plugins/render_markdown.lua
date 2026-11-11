local merged_opts, enabled = require("nvimine").get_plugin_config("render_markdown")

if not enabled then
    return {}
end

return {
    "MeanderingProgrammer/render-markdown.nvim",
    commit = "8e8795368391036643b622875a6da6a51bcd33f4",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = merged_opts,
    keys = {
        { "<leader>um", "<cmd>RenderMarkdown buf_toggle<cr>", ft = "markdown", desc = "Toggle markdown render" },
        { "<leader>uM", "<cmd>RenderMarkdown preview<cr>",    ft = "markdown", desc = "Markdown render preview (split)" },
    },
}
