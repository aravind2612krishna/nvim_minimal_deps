return {
    {
        'stevearc/aerial.nvim',
        opts = {
            on_attach = function(bufnr)
                -- Jump forwards/backwards with '{' and '}'
                vim.keymap.set("n", "[[", "<cmd>AerialPrev<CR>", { buffer = bufnr })
                vim.keymap.set("n", "]]", "<cmd>AerialNext<CR>", { buffer = bufnr })
            end,
        },
        cmd = { "AerialOpen" },
        config = true,
        -- Optional dependencies
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons"
        },
    },
    {
        "ivantokar/xmap.nvim",
        cmd = {"XmapToggle"},
        dependencies = {
            "nvim-treesitter/nvim-treesitter", -- Optional but recommended
        },
        config = function()
            require("xmap").setup({
                -- your configuration here
            })
        end,
    }
}
