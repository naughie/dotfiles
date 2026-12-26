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
        return root
    end

    return nil
end

return {
    root_dir = function(bufnr, on_dir)
        local root = find_js_project_root(bufnr)
        if root then on_dir(root) end
    end,
    settings = {
        -- https://github.com/denoland/vscode_deno
        deno = {
            lint = true,
            inlayHints = {
                parameterNames = { enabled = 'all', suppressWhenArgumentMatchesName = true },
                variableTypes = { enabled = true },
                parameterTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
    },
}
