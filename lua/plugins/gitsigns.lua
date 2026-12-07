return {
    {
        "lewis6991/gitsigns.nvim",
        -- event="BufEnter",
        lazy = true,
        cmd = "Gitsigns",
        opts = {
            sign_priority = 20,
            update_debounce = 300,
            on_attach = function(bufnr)
                local gitsigns = require('gitsigns')

                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                -- Navigation
                map('n', ']c', function()
                    if vim.wo.diff then
                        vim.cmd.normal({']c', bang = true})
                    else
                        gitsigns.nav_hunk('next')
                    end
                end)

                map('n', '[c', function()
                    if vim.wo.diff then
                        vim.cmd.normal({'[c', bang = true})
                    else
                        gitsigns.nav_hunk('prev')
                    end
                end)

                -- Actions
                map('n', '<leader>gs', gitsigns.stage_hunk)
                map('n', '<leader>gr', gitsigns.reset_hunk)

                map('v', '<leader>gs', function()
                    gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
                end)

                map('v', '<leader>gr', function()
                    gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
                end)

                map('n', '<leader>gS', gitsigns.stage_buffer)
                map('n', '<leader>gR', gitsigns.reset_buffer)
                map('n', '<leader>gp', gitsigns.preview_hunk)
                map('n', '<leader>gi', gitsigns.preview_hunk_inline)

                map('n', '<leader>gd', gitsigns.diffthis)

                map('n', '<leader>gD', function()
                    gitsigns.diffthis('~')
                end)

                map('n', '<leader>gQ', function() gitsigns.setqflist('all') end)
                map('n', '<leader>gq', gitsigns.setqflist)

                -- Toggles
                map('n', '<leader>gb', gitsigns.toggle_current_line_blame)
                -- map('n', '<leader>tw', gitsigns.toggle_word_diff)

                -- Text object
                map({'o', 'x'}, 'ih', gitsigns.select_hunk)
            end
        },
    },
    {
        "CoreyKaylor/diffbandit.nvim",
        cmd = { "DiffBanditGit", "DiffBanditGitCurrent" },
        opts = {
            git = {
                default_mode = "all",
                include_untracked = true,
            },
            ui = {
                connector_renderer = "kitty",
            },
        },
        config = function(_, opts)
            require("diffbandit").setup(opts)
        end,
    }
}
