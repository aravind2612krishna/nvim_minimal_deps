return{
    {
        'kontura/trails.nvim',
        dependencies = { 'neovim/nvim-lspconfig' },
        event = "VeryLazy",
        config = true,
        keys = {
            { -- lazy style key map
                -- Choose your own keys, this works for me
                "<leader>si",
                function ()
                    vim.lsp.buf.incoming_calls()
                end,
                desc = "LSP: [S]earch [I]ncoming Calls",
            },
            {
                "<leader>so",
                function ()
                    vim.lsp.buf.outgoing_calls()
                end,
                desc = "LSP: [S]earch [O]utgoing Calls",
            },
        },
    },
    {
        "bassamsdata/namu.nvim",
        cmd = "Namu",
        opts = {
            -- Enable symbols navigator which is the default
            ui_select = { enable = true }, -- vim.ui.select() wrapper
        }
    },
    {
        "retran/meow.yarn.nvim",
        enabled = false,
        dependencies = { "MunifTanjim/nui.nvim" },
        cmd = "MeowYarn",
        keys = {
            { -- lazy style key map
                -- Choose your own keys, this works for me
                "<leader>si",
                "<cmd>MeowYarn call<cr>",
                desc = "LSP: [S]earch [I]ncoming Calls",
            },
        },
        config = function()
            require("meow.yarn").setup()
        end,
    },
    {
        'lafarr/hierarchy.nvim',
        enabled = false,
        cmd = "FunctionReferences",
        config = function(_, opts)
            require('hierarchy').setup(opts)
        end

    },
    {
        "jmacadie/telescope-hierarchy.nvim",
        enabled = false,
        dependencies = {
            {
                "nvim-telescope/telescope.nvim",
                dependencies = { "nvim-lua/plenary.nvim" },
            },
        },
        keys = {
            { -- lazy style key map
                -- Choose your own keys, this works for me
                "<leader>si",
                "<cmd>Telescope hierarchy incoming_calls<cr>",
                desc = "LSP: [S]earch [I]ncoming Calls",
            },
            {
                "<leader>so",
                "<cmd>Telescope hierarchy outgoing_calls<cr>",
                desc = "LSP: [S]earch [O]utgoing Calls",
            },
        },
        opts = {
            -- don't use `defaults = { }` here, do this in the main telescope spec
            extensions = {
                hierarchy = {
                    -- telescope-hierarchy.nvim config, see below
                },
                -- no other extensions here, they can have their own spec too
            },
        },
        config = function(_, opts)
            -- Calling telescope's setup from multiple specs does not hurt, it will happily merge the
            -- configs for us. We won't use data, as everything is in it's own namespace (telescope
            -- defaults, as well as each extension).
            require("telescope").setup(opts)
            require("telescope").load_extension("hierarchy")
        end,
    },
    {
        "error311/wayfinder.nvim",
        cmd = {"Wayfinder"},
        enabled = false,
        keys = {
            {
                "<leader>wf", "<Plug>(WayfinderOpen)", { desc = "Wayfinder" },
            }
        },
        opts = {
            layout = {
                width = 0.88,
                height = 0.72,
            },
        },
        config = function(_, opts)
            require("wayfinder").setup(opts)
        end
    },
}
