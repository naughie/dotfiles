return {
    {
        "naughie/nvim-router.nvim",
        lazy = true,
        opts = function(plugin)
            return {
                plugin_dir = plugin.dir,
                ns = { "buffer-switcher", "lazy-filer", "my-ui", "rg-fancy", "termplexer" },
                force = false,
            }
        end,
    },
}
