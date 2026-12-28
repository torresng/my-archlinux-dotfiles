-- ==========================================
-- Basic Editor Settings
-- ==========================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true             -- Show line numbers
opt.relativenumber = true     -- Relative line numbers (for easy jumping)
opt.mouse = ""                -- Disable mouse support
opt.clipboard = "unnamedplus" -- Sync with system clipboard
opt.ignorecase = true         -- Case-insensitive search
opt.smartcase = true          -- Case-sensitive when uppercase is included
opt.signcolumn = "yes"        -- Always show sign column (prevents layout shifting)
opt.updatetime = 250          -- Faster completion/update response time
opt.splitright = true         -- Open vertical splits to the right
opt.splitbelow = true         -- Open horizontal splits below
opt.termguicolors = true      -- Enable 24-bit RGB colors
opt.expandtab = true          -- Use spaces instead of tabs
opt.shiftwidth = 4            -- Default indentation of 4 spaces
opt.tabstop = 4

-- Basic Keymaps
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
vim.keymap.set({ "n", "x" }, "Q", "<Nop>", { desc = "Disable Ex mode / multicursor toggle" })

--vim.pack.add{
--  { src = 'https://github.com/neovim/nvim-lspconfig' },
--}

require("config/lazy")
require("config/golang")
require("config/markdown-preview")

-- Path to the directory for markdown-preview.nvim images, relative to the current directory (empty uses the plugin default).
vim.g.mkdp_images_path = ""
