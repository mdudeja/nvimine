local merged_opts, enabled = require("nvimine").get_plugin_config("sidekick")

if not enabled then
    return {}
end

return {
    "folke/sidekick.nvim",
    commit = "3d80a47e6375f6d647c9695d3afea6fa1b3275df",
    -- Load with the first file so NES is active before any key is pressed
    event = "User FilePost",
    opts = merged_opts or {},
    keys = {
        {
            "<tab>",
            function()
                -- Jump to a pending NES, then apply it; otherwise <C-i>
                if not require("sidekick").nes_jump_or_apply() then
                    return "<C-i>"
                end
            end,
            expr = true,
            desc = "Goto/Apply Copilot NES",
        },
    },
}
