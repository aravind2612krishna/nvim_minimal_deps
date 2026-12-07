return {
    {
        'MeanderingProgrammer/render-markdown.nvim',
        ft = "markdown",
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
        -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
        ---@module 'render-markdown'
        ---@type render.md.UserConfig
        opts = {},
    },
    {
        "kais-radwan/ascii-mermaid",
        ft = { "markdown" },
        enabled = false,
        dependencies = { "nvim-lua/plenary.nvim" },
        config = true,
    },
    {
        "selimacerbas/markdown-preview.nvim",
        dependencies = { "selimacerbas/live-server.nvim" },
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        config = function()
            require("markdown_preview").setup({
                -- all optional; sane defaults shown
                instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
                port = 0,         -- 0 = auto (8421 for takeover, OS-assigned for multi)
                open_browser = true,
                default_theme = "dark", -- "dark" or "light"; initial preview theme
                debounce_ms = 300,
            })
        end,
    },
    {
        "delphinus/md-render.nvim",
        version = "*",
        dependencies = {
            { "nvim-tree/nvim-web-devicons", version = "*" }, -- optional: file type icons in code blocks
            { "delphinus/budoux.lua", version = "*" }, -- optional: CJK phrase-level line breaking
        },
        keys = {
            { "<leader>mp", "<Plug>(md-render-preview)",     desc = "Markdown preview (toggle)" },
            { "<leader>mt", "<Plug>(md-render-preview-tab)", desc = "Markdown preview in tab (toggle)" },
            { "<leader>md", "<Plug>(md-render-demo)",        desc = "Markdown render demo" },
        },
    }
}

