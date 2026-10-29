local merged_opts, enabled = require("nvimine").get_plugin_config("ts_expand_hover")

if not enabled then
    return {}
end

return {
    "nemanjamalesija/ts-expand-hover.nvim",
    commit = "8b9a5b7e5385df10c8778a6e19d42e72dca10168",
    ft = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
    opts = merged_opts,
}
