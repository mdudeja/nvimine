local merged_opts, enabled = require("nvimine").get_plugin_config("oklch_color_picker")

if not enabled then
    return {}
end

return {
    "eero-lehtinen/oklch-color-picker.nvim",
    commit = "4620692b0364572bc60bd506c35dc7b7a148f355",
    -- v5 requires Neovim 0.12
    cond = vim.fn.has("nvim-0.12") == 1,
    event = "User FilePost",
    opts = merged_opts,
    keys = {
        { "<leader>v",  function() require("oklch-color-picker").pick_under_cursor() end, desc = "Color pick under cursor" },
        { "<leader>uo", function() require("oklch-color-picker").highlight.toggle() end,  desc = "Toggle color highlights" },
    },
}
