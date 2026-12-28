return {
    {
        "naughie/my-ui.nvim",
        lazy = true,
        opts = function(plugin)
            return {
                plugin_dir = plugin.dir,
                rpc_ns = "my-ui",
                border = {
                    hl_group = "Keyword",
                },
            }
        end,
    },
}
