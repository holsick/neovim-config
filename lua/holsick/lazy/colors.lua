return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000, -- Load before other plugins
        config = function()
            require("rose-pine").setup({
                variant = "moon",
                dark_variant = "moon",
                disable_italics = true,
                -- Override moon palette: deep void-of-space darkness, rose-pine accents unchanged
                palette = {
                    moon = {
                        base           = "#000000", --"#080710", -- near-black void
                        surface        = "#0f0d1a", -- slightly lighter, still very dark
                        overlay        = "#181525", -- dark overlay for floats/popups
                        highlight_low  = "#0d0b18",
                        highlight_med  = "#1a172a",
                        highlight_high = "#252235",
                        -- NC inactive window bg
                        _nc            = "#080710",
                    },
                },
                highlight_groups = {
                    -- Solid dark background for floating windows
                    NormalFloat = { bg = "base" },
                    FloatBorder = { bg = "base", fg = "muted" },
                    FloatTitle = { bg = "base", fg = "love" },
                    -- Telescope: consistent void background
                    TelescopeNormal = { bg = "base" },
                    TelescopeBorder = { bg = "base", fg = "muted" },
                    TelescopePromptNormal = { bg = "surface" },
                    TelescopePromptBorder = { bg = "surface", fg = "muted" },
                    TelescopePromptTitle = { bg = "love", fg = "base" },
                    TelescopeResultsNormal = { bg = "base" },
                    TelescopeResultsBorder = { bg = "base", fg = "muted" },
                    TelescopePreviewNormal = { bg = "base" },
                    TelescopePreviewBorder = { bg = "base", fg = "muted" },
                    -- DAP UI floats
                    NvimDapUI = { bg = "base" },
                },
            })
            vim.cmd.colorscheme("rose-pine-moon")
        end,
    },
}
