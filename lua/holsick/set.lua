vim.opt.guicursor = ""                -- Block cursor in all modes
vim.opt.nu = true                     -- Absolute line numbers
vim.opt.relativenumber = true         -- Relative line numbers

vim.opt.tabstop = 4                   -- Tab width
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true              -- Spaces instead of tabs
vim.opt.smartindent = true

vim.opt.wrap = false                  -- No line wrapping

vim.opt.swapfile = false              -- No swap/backup files
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true               -- Persistent undo history

vim.opt.hlsearch = false              -- No persistent search highlight
vim.opt.incsearch = true              -- Incremental search

-- Force true color escape sequences for st terminal (st-256color doesn't
-- advertise RGB in terminfo, but the terminal itself supports it fine)
vim.env.COLORTERM = "truecolor"
vim.opt.termguicolors = true          -- 24-bit color

vim.opt.scrolloff = 8                 -- Lines visible above/below cursor
vim.opt.signcolumn = "yes"            -- Always show sign column
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50               -- Fast CursorHold events
vim.opt.colorcolumn = "80"            -- Vertical guide at column 80
