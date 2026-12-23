-- ==========================================
-- 1. 基础编辑器设置
-- ==========================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true             -- 显示行号
opt.relativenumber = true     -- 相对行号（方便跳转）
opt.mouse = "a"               -- 启用鼠标
opt.clipboard = "unnamedplus" -- 与系统剪贴板同步
opt.ignorecase = true         -- 搜索忽略大小写
opt.smartcase = true          -- 包含大写时区分大小写
opt.signcolumn = "yes"        -- 始终显示左侧符号列（防抖动）
opt.updatetime = 250          -- 加快响应速度
opt.splitright = true         -- 垂直分屏在右侧打开
opt.splitbelow = true         -- 水平分屏在下方打开
opt.termguicolors = true      -- 真彩色支持
opt.expandtab = true          -- 空格替代 Tab
opt.shiftwidth = 4            -- 默认缩进 4 空格
opt.tabstop = 4

-- 基础快捷键
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "清除搜索高亮" })
vim.keymap.set({ "n", "x" }, "Q", "<Nop>", { desc = "停用 multicursor 切换" })

vim.pack.add{
  { src = 'https://github.com/neovim/nvim-lspconfig' },
}

require("config/golang")
require("config/lazy")
