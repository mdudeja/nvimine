local _, enabled = require("nvimine").get_plugin_config("lspconfig")

if not enabled then
    return {}
end

return {
    "neovim/nvim-lspconfig",
    commit = "77b7432d4770d23b277d37923e5a08a442d8bb07",
    event = "User FilePost"
}
