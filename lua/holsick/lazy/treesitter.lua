return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false, -- new nvim-treesitter does not support lazy-loading
        build = ":TSUpdate",
        config = function()
            -- Install parsers (async)
            require("nvim-treesitter").install({
                "python", "go", "gomod", "gosum",
                "javascript", "typescript", "tsx",
                "rust", "c", "cpp",
                "java",
                "lua", "bash",
                "dockerfile", "hcl", "terraform",
                "json", "yaml", "toml",
                "vimdoc", "markdown", "markdown_inline",
                "html", "css",
            })

            -- Enable treesitter highlighting via FileType autocmd (new API)
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("ts_highlight", { clear = true }),
                callback = function(ev)
                    -- Skip very large files (>100KB)
                    local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(ev.buf))
                    if ok and stats and stats.size > 100 * 1024 then return end
                    pcall(vim.treesitter.start, ev.buf)
                end,
            })

            -- Enable treesitter-based indentation
            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("ts_indent", { clear = true }),
                callback = function()
                    if pcall(require, "nvim-treesitter.indent") then
                        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },

    -- Show code context (function name, class, etc.) at top of buffer
    {
        "nvim-treesitter/nvim-treesitter-context",
        config = function()
            require("treesitter-context").setup({
                max_lines = 4,
            })
        end,
    },
}
