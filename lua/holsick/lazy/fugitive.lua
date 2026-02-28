return {
    {
        "tpope/vim-fugitive",
        config = function()
            vim.keymap.set("n", "<leader>gs", vim.cmd.Git)

            -- Buffer-local keybindings inside fugitive windows
            local fugitive_group = vim.api.nvim_create_augroup("holsick_fugitive", {})
            vim.api.nvim_create_autocmd("BufWinEnter", {
                group = fugitive_group,
                pattern = "*",
                callback = function()
                    if vim.bo.ft ~= "fugitive" then
                        return
                    end
                    local buf = vim.api.nvim_get_current_buf()
                    local opts = { buffer = buf, remap = false }
                    vim.keymap.set("n", "<leader>p", function()
                        vim.cmd.Git("push")
                    end, opts)
                    vim.keymap.set("n", "<leader>P", function()
                        vim.cmd.Git({ "pull", "--rebase" })
                    end, opts)
                    -- Push and set upstream
                    vim.keymap.set("n", "<leader>t", function()
                        vim.cmd.Git({ "push", "-u", "origin" })
                    end, opts)
                end,
            })

            -- Diffget shortcuts for merge conflicts
            vim.keymap.set("n", "gu", "<cmd>diffget //2<CR>")
            vim.keymap.set("n", "gh", "<cmd>diffget //3<CR>")
        end,
    },
}
