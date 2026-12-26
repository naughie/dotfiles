local function find_js_project_root(bufnr)
    if vim.api.nvim_buf_get_name(bufnr) == "" then
        return nil
    end

    local root = vim.fs.root(bufnr, {
        { "deno.json", "deno.jsonc", "package.json" },
    })

    if not root then
        return nil
    end

    if vim.uv.fs_stat(root .. "/deno.json")
        or vim.uv.fs_stat(root .. "/deno.jsonc") then
        return nil
    end

    return root
end

return {
    cmd = function(dispatchers, config)
        local cmd = "tsc"

        if config.root_dir then
            local local_cmd = vim.fs.joinpath(
                config.root_dir, "node_modules", ".bin", "tsc"
            )

            if vim.fn.executable(local_cmd) == 1 then
                cmd = local_cmd
            end
        end

        return vim.lsp.rpc.start({ cmd, "--lsp", "--stdio" }, dispatchers)
    end,

    root_dir = function(bufnr, on_dir)
        local root = find_js_project_root(bufnr)
        if root then on_dir(root) end
    end,

    on_attach = function(client, bufnr)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
    end,

    settings = {
        ["js/ts"] = {
            inlayHints = {
                parameterNames = {
                    enabled = "all",
                    suppressWhenArgumentMatchesName = true,
                },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = false },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
    },
}
