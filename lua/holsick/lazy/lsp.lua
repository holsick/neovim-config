return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            -- Mason v2: package manager for LSP/DAP/formatters
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",

            -- Completion engine + sources
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
            "rafamadriz/friendly-snippets",

            -- LSP progress indicator
            "j-hui/fidget.nvim",
        },

        config = function()
            -- Fidget: subtle LSP progress in bottom-right
            require("fidget").setup({})

            -- Mason v2
            require("mason").setup({
                ui = { border = "rounded" },
            })

            -- Capabilities: applied to ALL servers via wildcard
            local cmp_lsp = require("cmp_nvim_lsp")
            local capabilities = vim.tbl_deep_extend(
                "force",
                {},
                vim.lsp.protocol.make_client_capabilities(),
                cmp_lsp.default_capabilities()
            )
            vim.lsp.config("*", { capabilities = capabilities })

            -- Server-specific settings (no setup_handlers in v2 — just vim.lsp.config)
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = {
                            library = vim.api.nvim_get_runtime_file("", true),
                            checkThirdParty = false,
                        },
                    },
                },
            })

            vim.lsp.config("gopls", {
                settings = {
                    gopls = {
                        analyses = { unusedparams = true, shadow = true },
                        staticcheck = true,
                        gofumpt = true,
                    },
                },
            })

            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        checkOnSave = { command = "clippy" },
                    },
                },
            })

            -- mason-lspconfig v2: ensure_installed + automatic_enable (default true)
            -- automatically calls vim.lsp.enable() for every installed server
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "basedpyright",
                    "gopls",
                    "rust_analyzer",
                    "clangd",
                    "ts_ls",
                    "jdtls",
                    "terraformls",
                    "ansiblels",
                    "dockerls",
                    "docker_compose_language_service",
                },
            })

            -- Diagnostic display
            vim.diagnostic.config({
                float = {
                    focusable = false,
                    style = "minimal",
                    border = "rounded",
                    source = true,
                    header = "",
                    prefix = "",
                },
            })

            -- nvim-cmp: completion setup
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            require("luasnip.loaders.from_vscode").lazy_load()

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-p>"] = cmp.mapping.select_prev_item(),
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-y>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-Space>"] = cmp.mapping.complete(),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                }, {
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },
}
