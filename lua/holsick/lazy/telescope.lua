return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            require("telescope").setup({
                defaults = {
                    preview = {
                        -- Disable telescope's own treesitter integration: it depends on
                        -- nvim-treesitter.configs which no longer exists in new treesitter.
                        -- We rely on our FileType autocmd to call vim.treesitter.start() instead.
                        treesitter = false,
                    },
                    layout_strategy = 'vertical',
                    layout_config = { height = 0.95 },
                },
            })

            local builtin = require("telescope.builtin")

            vim.keymap.set("n", "<leader>pf", builtin.find_files, {})
            vim.keymap.set("n", "<C-p>", builtin.git_files, {})
            vim.keymap.set("n", "<leader>pws", function()
                builtin.grep_string({ search = vim.fn.expand("<cword>") })
            end)
            vim.keymap.set("n", "<leader>pWs", function()
                builtin.grep_string({ search = vim.fn.expand("<cWORD>") })
            end)
            vim.keymap.set("n", "<leader>ps", function()
                builtin.grep_string({ search = vim.fn.input("Grep > ") })
            end)
            vim.keymap.set("n", "<leader>vh", builtin.help_tags, {})
        end,
    },
}
