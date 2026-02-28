return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            -- Debug UI with toggleable panels
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            -- Auto-install debug adapters via Mason
            "jay-babu/mason-nvim-dap.nvim",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            -- Install debug adapters
            require("mason-nvim-dap").setup({
                ensure_installed = {
                    "debugpy",          -- Python
                    "delve",            -- Go
                    "codelldb",         -- Rust, C/C++
                    "js-debug-adapter", -- JS/TS
                },
                handlers = {},
            })

            -- DAP UI: each panel opens individually on the right side
            dapui.setup({
                layouts = {
                    {
                        elements = {
                            { id = "scopes", size = 0.25 },
                            { id = "breakpoints", size = 0.25 },
                            { id = "stacks", size = 0.25 },
                            { id = "watches", size = 0.25 },
                        },
                        position = "right",
                        size = 40,
                    },
                    {
                        elements = {
                            { id = "repl", size = 0.5 },
                            { id = "console", size = 0.5 },
                        },
                        position = "bottom",
                        size = 10,
                    },
                },
            })

            -- Debug control keybindings
            vim.keymap.set("n", "<F8>", dap.continue, { desc = "Debug: Continue" })
            vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Debug: Step over" })
            vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Debug: Step into" })
            vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Debug: Step out" })
            vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
            vim.keymap.set("n", "<leader>B", function()
                dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end, { desc = "Conditional breakpoint" })

            -- Toggle individual DAP UI panels
            vim.keymap.set("n", "<leader>dr", function() dapui.toggle({ layout = 2, reset = true }) end,
                { desc = "Toggle REPL/Console" })
            vim.keymap.set("n", "<leader>ds", function() dapui.float_element("stacks") end,
                { desc = "Debug: Stacks" })
            vim.keymap.set("n", "<leader>dw", function() dapui.float_element("watches") end,
                { desc = "Debug: Watches" })
            vim.keymap.set("n", "<leader>db", function() dapui.float_element("breakpoints") end,
                { desc = "Debug: Breakpoints" })
            vim.keymap.set("n", "<leader>dS", function() dapui.float_element("scopes") end,
                { desc = "Debug: Scopes" })
            vim.keymap.set("n", "<leader>dc", function() dapui.float_element("console") end,
                { desc = "Debug: Console" })

            -- Auto open/close DAP UI on debug events
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end
        end,
    },
}
