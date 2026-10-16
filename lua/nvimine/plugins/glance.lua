local merged_opts, enabled = require("nvimine").get_plugin_config("glance")

if not enabled then
    return {}
end

return {
    "DNLHC/glance.nvim",
    commit = "5a8eab1c1c48bfa19a33b556328a3c553138366e",
    cmd = "Glance",
    opts = merged_opts,
    keys = {
        { "gd", "<cmd>Glance definitions<cr>",      desc = "Glance definitions" },
        { "gR", "<cmd>Glance references<cr>",       desc = "Glance references" },
        { "gY", "<cmd>Glance type_definitions<cr>", desc = "Glance type definitions" },
        { "gM", "<cmd>Glance implementations<cr>",  desc = "Glance implementations" },
    },
}
