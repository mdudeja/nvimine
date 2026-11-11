local _, enabled = require("nvimine").get_plugin_config("treesitter")

if not enabled then
    return {}
end

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    commit = "a2f694478be07f89c2d03cc17858a8745a400c4b",
    lazy = false,
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSInstall", "TSBufEnable", "TSBufDisable", "TSModuleInfo" },
    build = ":TSUpdate | TSInstallAll",
}
