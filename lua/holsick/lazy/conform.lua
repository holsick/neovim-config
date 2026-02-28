return {
    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        keys = {
            {
                "<leader>f",
                function()
                    require("conform").format({ async = true, lsp_fallback = true })
                end,
                desc = "Format buffer",
            },
        },
        opts = {
            formatters_by_ft = {
                python = { "ruff_organize_imports", "ruff_format" },
                go = { "goimports", "gofmt" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                javascriptreact = { "prettier" },
                typescriptreact = { "prettier" },
                json = { "prettier" },
                rust = { "rustfmt" },
                c = { "clang-format" },
                cpp = { "clang-format" },
                lua = { "stylua" },
                terraform = { "terraform_fmt" },
                java = { "google-java-format" },
            },
            format_on_save = {
                timeout_ms = 5000,
                lsp_fallback = true,
            },
        },
    },
}
