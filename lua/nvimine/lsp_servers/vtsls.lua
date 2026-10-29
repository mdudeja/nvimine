local on_attach = require("nvimine.lsp_servers.mapOverridesOnAttach")("typescript")
local capabilities = require("nvimine.lsp_servers.serverCapabilities")

local root_markers = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }

-- Picks (or asks for) the destination file of a "Move to file" refactor
local function move_to_file_refactoring(client, command)
    local action, uri, range = command.arguments[1], command.arguments[2], command.arguments[3]
    local fname = vim.uri_to_fname(uri)

    local function move(new_file)
        client:request("workspace/executeCommand", {
            command = command.command,
            arguments = { action, uri, range, new_file },
        })
    end

    client:request("workspace/executeCommand", {
        command = "typescript.tsserverRequest",
        arguments = {
            "getMoveToRefactoringFileSuggestions",
            {
                file = fname,
                startLine = range.start.line + 1,
                startOffset = range.start.character + 1,
                endLine = range["end"].line + 1,
                endOffset = range["end"].character + 1,
            },
        },
    }, function(_, result)
        local files = vim.tbl_get(result or {}, "body", "files") or {}
        table.insert(files, 1, "Enter new path...")

        vim.ui.select(files, {
            prompt = "Select move destination:",
            format_item = function(f)
                return vim.fn.fnamemodify(f, ":~:.")
            end,
        }, function(choice)
            if choice == files[1] then
                vim.ui.input({
                    prompt = "Enter move destination:",
                    default = vim.fn.fnamemodify(fname, ":h") .. "/",
                    completion = "file",
                }, function(new_file)
                    if new_file then
                        move(new_file)
                    end
                end)
            elseif choice then
                move(choice)
            end
        end)
    end)
end

vim.lsp.config("vtsls", {
    cmd = { "vtsls", "--stdio" },
    init_options = { hostInfo = "neovim" },
    filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
    root_dir = function(bufnr, on_dir)
        -- Lock files and .git have equal priority
        local project_root = vim.fs.root(bufnr, { root_markers, { ".git" } })

        -- Leave deno projects to denols
        local deno_root = vim.fs.root(bufnr, { "deno.json", "deno.jsonc" })
        local deno_lock_root = vim.fs.root(bufnr, { "deno.lock" })
        if deno_lock_root and (not project_root or #deno_lock_root > #project_root) then
            return
        end
        if deno_root and (not project_root or #deno_root >= #project_root) then
            return
        end

        on_dir(project_root or vim.fn.getcwd())
    end,
    -- Same settings as VS Code's TypeScript extension
    settings = {
        complete_function_calls = true,
        vtsls = {
            -- Use the bundled TypeScript, not the project's: expandable hover and
            -- js/ts.hover.maximumLength need TypeScript 5.9+.
            -- :LspTypescriptSelectVersion switches per session.
            autoUseWorkspaceTsdk = false,
            enableMoveToFileCodeAction = true,
            experimental = {
                completion = { enableServerSideFuzzyMatch = true },
            },
        },
        ["js/ts"] = {
            hover = { maximumLength = 100000 },
        },
        typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            suggest = { completeFunctionCalls = true },
        },
        javascript = {
            updateImportsOnFileMove = { enabled = "always" },
        },
    },
    commands = {
        ["_typescript.moveToFileRefactoring"] = function(command, ctx)
            local client = assert(vim.lsp.get_client_by_id(ctx.client_id))
            move_to_file_refactoring(client, command)
        end,
    },
    on_attach = function(client, bufnr)
        -- vtsls only sends js/ts.hover.maximumLength to tsserver on its first
        -- LSP feature request. ts-expand-hover talks to tsserver directly, so
        -- until then hovers are truncated and can't be expanded.
        client:exec_cmd({
            command = "typescript.tsserverRequest",
            title = "Configure hover length",
            arguments = {
                "configure",
                { preferences = { maximumHoverLength = vim.tbl_get(client.settings, "js/ts", "hover", "maximumLength") } },
            },
        }, { bufnr = bufnr })

        vim.api.nvim_buf_create_user_command(bufnr, "LspTypescriptSourceAction", function()
            local source_actions = vim.tbl_filter(function(action)
                return vim.startswith(action, "source.")
            end, client.server_capabilities.codeActionProvider.codeActionKinds)

            vim.lsp.buf.code_action({
                context = {
                    only = source_actions,
                    diagnostics = {},
                },
            })
        end, {})

        -- Go to source definition command
        vim.api.nvim_buf_create_user_command(bufnr, "LspTypescriptGoToSourceDefinition", function()
            local win = vim.api.nvim_get_current_win()
            local params = vim.lsp.util.make_position_params(win, client.offset_encoding)
            client:exec_cmd({
                command = "typescript.goToSourceDefinition",
                title = "Go to source definition",
                arguments = { params.textDocument.uri, params.position },
            }, { bufnr = bufnr }, function(err, result)
                if err then
                    vim.notify("Go to source definition failed: " .. err.message, vim.log.levels.ERROR)
                    return
                end
                if not result or vim.tbl_isempty(result) then
                    vim.notify("No source definition found", vim.log.levels.INFO)
                    return
                end
                vim.lsp.util.show_document(result[1], client.offset_encoding, { focus = true })
            end)
        end, { desc = "Go to source definition" })

        vim.api.nvim_buf_create_user_command(bufnr, "LspTypescriptSelectVersion", function()
            client:exec_cmd({ command = "typescript.selectTypeScriptVersion", title = "Select TypeScript version" },
                { bufnr = bufnr })
        end, { desc = "Select TypeScript version" })

        on_attach(client, bufnr)
    end,
    capabilities = capabilities,
})

vim.lsp.enable("vtsls")
