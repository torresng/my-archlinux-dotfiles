-- 1. 外掛安裝/更新後的建置動作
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

-- 2. markdown-preview.nvim 的全域設定（在載入前設好）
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
vim.g.mkdp_images_path = "" -- 或 vim.fn.expand("~/.markdown_images")，二選一
vim.g.mkdp_filetypes = { "markdown" }
vim.g.mkdp_theme = "dark"
vim.g.mkdp_combine_preview = 0
vim.g.mkdp_combine_preview_auto_refresh = 1

-- 3. 宣告所有外掛（依賴放前面）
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
  -- 若還需要 neoconf / neodev 再取消註解：
  -- { src = "https://github.com/folke/neoconf.nvim" },
  -- { src = "https://github.com/folke/neodev.nvim" },
}, { load = true })

-- 4. 各外掛的 setup() 與快捷鍵
require("tokyonight").setup({
  style = "night",
  transparent = true,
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
  winopts = {
    height = 0.85,
    width = 0.85,
    preview = { layout = "flex" },
  },
})
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "搜尋檔案 (Find Files)" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "全域文字搜尋 (Live Grep / rg)" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "切換已開啟分頁 (Buffers)" })
vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua help_tags<cr>", { desc = "搜尋 Neovim 說明文件" })
vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "最近開啟過的檔案" })

local ts = require("nvim-treesitter")
local languages = { "lua", "vim", "vimdoc", "query", "bash", "c", "python" }
ts.setup({})
ts.install(languages)
vim.api.nvim_create_autocmd("FileType", {
  pattern = languages,
  callback = function() vim.treesitter.start() end,
})

vim.keymap.set("n", "<Leader>g", "<cmd>LazyGit<CR>", { desc = "Open LazyGit" })
