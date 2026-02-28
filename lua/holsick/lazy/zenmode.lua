return {
    {
        "folke/zen-mode.nvim",
        dependencies = { "folke/twilight.nvim" },
        keys = {
            -- Zen mode: comfortable editing width with line numbers
            {
                "<leader>zz",
                function()
                    require("zen-mode").setup({
                        window = {
                            width = 90,
                            options = {
                                number = true,
                                relativenumber = true,
                            },
                        },
                    })
                    require("zen-mode").toggle()
                    vim.wo.wrap = false
                    vim.wo.linebreak = false
                end,
                desc = "Zen mode",
            },
            -- Presentation mode: minimal, no line numbers
            {
                "<leader>zZ",
                function()
                    require("zen-mode").setup({
                        window = {
                            width = 80,
                            options = {
                                number = false,
                                relativenumber = false,
                                signcolumn = "no",
                            },
                        },
                    })
                    require("zen-mode").toggle()
                    vim.wo.wrap = false
                    vim.wo.linebreak = false
                end,
                desc = "Presentation mode",
            },
        },
    },
}
