return {
    {
        "folke/trouble.nvim",
        opts = {},
        keys = {
            { "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Toggle trouble" },
            { "[t", "<cmd>Trouble diagnostics next<cr>", desc = "Next trouble item" },
            { "]t", "<cmd>Trouble diagnostics prev<cr>", desc = "Prev trouble item" },
        },
    },
}
