return {
    {
        "dlyongemallo/diffview-plus.nvim",
        cmd = { "DiffviewOpen", "DiffviewFileHistory" },
        opts = {
            view = {
                -- Configure the layout and behavior of different types of views.
                merge_tool = {
                    -- Config for conflicted files in diff views during a merge or rebase.
                    -- layout = "diff4_mixed",
                    disable_diagnostics = true, -- Temporarily disable diagnostics for diff buffers while in the view.
                    winbar_info = true, -- See |diffview-config-view.x.winbar_info|
                },
            },
        },
    },
    {
        "esmuellert/codediff.nvim",
        dependencies = { "MunifTanjim/nui.nvim" },
        cmd = "CodeDiff",
    },
    {
        "lionyxml/gitlineage.nvim",
        dependencies = {
            "sindrets/diffview.nvim", -- optional, for open_diff feature
        },
        keys = {
            {
                "<leader>gh",
                mode = "v",
                function ()
                    require("gitlineage").show_history()
                end,
                desc = "Git history for selected lines"
            }
        },
        config = function()
            require("gitlineage").setup({ keymap = "<leader>gh" })
        end
    },
    {
        "https://forge.barrettruth.com/barrettruth/diffs.nvim",
        cmd = "Diff",
        event = "VeryLazy",
        init = function()
            vim.g.diffs = {
                integrations = {
                    fugitive = true,
                    neogit = true,
                    neojj = true,
                    gitsigns = true,
                },
                conflict = {
                    enabled = true,
                    disable_diagnostics = true,
                    show_virtual_text = true,
                    show_actions = true,
                    keymaps = {
                        ours = '<leader>co',
                        theirs = '<leader>ct',
                        both = '<leader>cb',
                        none = '<leader>c0',
                        next = ']x',
                        prev = '[x',
                    },
                },
            }

        end,

    }
}
