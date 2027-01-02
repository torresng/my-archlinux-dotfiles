-- 1. Build steps after plugin install/update
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end

    if name == "nvim-treesitter" then
      if not ev.data.active then vim.cmd.packadd(name) end
      vim.cmd("TSUpdate")
    elseif name == "markdown-preview.nvim" then
      if not ev.data.active then vim.cmd.packadd(name) end
      vim.fn["mkdp#util#install"]()
    end
  end,
})

-- 2. Global settings for markdown-preview.nvim (set before loading)
vim.g.mkdp_auto_start = 0
vim.g.mkdp_auto_close = 1
vim.g.mkdp_refresh_slow = 0
vim.g.mkdp_command_for_global = 0
vim.g.mkdp_open_to_the_world = 0
vim.g.mkdp_open_ip = ""
vim.g.mkdp_browser = "firefox"
vim.g.mkdp_echo_preview_url = 0
vim.g.mkdp_browserfunc = ""
vim.g.mkdp_preview_options = {
  mkit = {},
  katex = {},
  uml = {},
  maid = {},
  disable_sync_scroll = 0,
  sync_scroll_type = "middle",
  hide_yaml_meta = 1,
  sequence_diagrams = {},
  flowchart_diagrams = {},
  content_editable = false,
  disable_filename = 0,
  toc = {},
}
vim.g.mkdp_markdown_css = ""
vim.g.mkdp_highlight_css = ""
vim.g.mkdp_port = ""
vim.g.mkdp_page_title = "「${name}」"
vim.g.mkdp_images_path = "" -- or vim.fn.expand("~/.markdown_images"), pick one
vim.g.mkdp_filetypes = { "markdown" }
vim.g.mkdp_theme = "dark"
vim.g.mkdp_combine_preview = 0
vim.g.mkdp_combine_preview_auto_refresh = 1

-- 3. Declare all plugins (dependencies first)
vim.pack.add({
  { src = "https://github.com/folke/tokyonight.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
  { src = "https://github.com/windwp/nvim-autopairs" },
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/iamcco/markdown-preview.nvim" },
  { src = "https://github.com/folke/which-key.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/kdheepak/lazygit.nvim" },
  { src = "https://github.com/mrcjkb/rustaceanvim" },
  { src = "https://github.com/CoreyKaylor/diffbandit.nvim" },
  -- Uncomment if you also need neoconf / neodev:
  -- { src = "https://github.com/folke/neoconf.nvim" },
  -- { src = "https://github.com/folke/neodev.nvim" },
}, { load = true })

-- 4. setup() and keymaps for each plugin
require("tokyonight").setup({
  style = "night",
  transparent = true,
})
require("diffbandit").setup({})

-- tokyonight 的 transparent 只清 Normal/NormalNC/SignColumn 等，
-- 這裡把 float、Pmenu、狀態列、blink.cmp、fzf title 的背景也清成透明
local clear_bg = {
  "NormalFloat", "FloatBorder", "FloatTitle",
  "Pmenu", "PmenuKind", "PmenuExtra", "PmenuThumb", "PmenuSbar",
  "StatusLine", "StatusLineNC", "WinBar", "WinBarNC", "MsgSeparator",
  "TabLine",
  "BlinkCmpMenu", "BlinkCmpMenuBorder", "BlinkCmpDoc", "BlinkCmpDocBorder", "BlinkCmpSignatureHelp",
  "FzfLuaTitle", "FzfLuaPreviewTitle",
}
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    for _, g in ipairs(clear_bg) do
      local h = vim.api.nvim_get_hl(0, { name = g })
      h.bg = nil
      vim.api.nvim_set_hl(0, g, h)
    end
    -- 浮窗邊框／標題跟 fzf popup 一致用 Comment 灰 #565f89
    -- （只取 fg，唔要 Comment 的 italic）
    local comment_fg = vim.api.nvim_get_hl(0, { name = "Comment" }).fg
    for _, g in ipairs({ "FloatBorder", "FloatTitle" }) do
      local h = vim.api.nvim_get_hl(0, { name = g })
      h.fg = comment_fg
      vim.api.nvim_set_hl(0, g, h)
    end
  end,
})
vim.cmd.colorscheme("tokyonight")

require("nvim-autopairs").setup({})

require("blink.cmp").setup({
  keymap = { preset = "enter" },
  completion = {
    documentation = { auto_show = true, auto_show_delay_ms = 200 },
    accept = { auto_brackets = { enabled = true } },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
})

require("fzf-lua").setup({
  -- fzf 配色取自当前 colorscheme；gutter 用终端默认背景保持透明。
  -- 注意 [1] = true 要放 defaults 裡，寫頂層會被 setup() 當成 profile 名吃掉。
  defaults = {
    fzf_colors = {
      true,
      ["border"] = { "fg", "Comment" },
      ["separator"] = { "fg", "Comment" },
      ["scrollbar"] = { "fg", "Comment" },
    },
  },
  hls = {
    normal = "Normal",
    border = "Comment",
    preview_normal = "Normal",
    preview_border = "Comment",
  },
  winopts = {
    height = 0.85,
    width = 0.85,
    backdrop = false,
    preview = { layout = "flex" },
  },
})
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live Grep (rg)" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua help_tags<cr>", { desc = "Neovim Help" })
vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent Files" })

local ts = require("nvim-treesitter")
local languages = { "lua", "vim", "vimdoc", "query", "bash", "c", "python" }
ts.setup({})
ts.install(languages)
vim.api.nvim_create_autocmd("FileType", {
  pattern = languages,
  callback = function() vim.treesitter.start() end,
})

vim.keymap.set("n", "<Leader>g", "<cmd>LazyGit<CR>", { desc = "Open LazyGit" })
