return {
    {
        "lewis6991/gitsigns.nvim",
        event = "BufReadPre",
        opts = {
            signs = {
                add = { text = "+" },
                change = { text = "~" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
            },
            on_attach = function(bufnr)
                local gs = package.loaded.gitsigns
                local opts = function(desc)
                    return { buffer = bufnr, desc = desc }
                end

                -- Hunk navigation
                vim.keymap.set("n", "]h", gs.next_hunk, opts("Next hunk"))
                vim.keymap.set("n", "[h", gs.prev_hunk, opts("Prev hunk"))

                -- Hunk actions
                vim.keymap.set("n", "<leader>gp", gs.preview_hunk, opts("Preview hunk"))
                vim.keymap.set("n", "<leader>gr", gs.reset_hunk, opts("Reset hunk"))
                vim.keymap.set("n", "<leader>gR", gs.reset_buffer, opts("Reset buffer"))
                vim.keymap.set("n", "<leader>gS", gs.stage_hunk, opts("Stage hunk"))
                vim.keymap.set("n", "<leader>gu", gs.undo_stage_hunk, opts("Undo stage hunk"))

                -- Blame
                vim.keymap.set("n", "<leader>gb", gs.toggle_current_line_blame, opts("Toggle line blame"))
                vim.keymap.set("n", "<leader>gB", function() gs.blame_line({ full = true }) end,
                    opts("Full blame"))

                -- Diff
                vim.keymap.set("n", "<leader>gd", gs.diffthis, opts("Diff this"))
            end,
        },
    },
}
