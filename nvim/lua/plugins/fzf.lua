return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- 顯示檔案圖示（建議安裝）
  keys = {
    -- 常用快捷鍵綁定（假設你的 Leader 鍵是空白鍵 Space）
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "搜尋檔案 (Find Files)" },
    { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "全域文字搜尋 (Live Grep / rg)" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "切換已開啟分頁 (Buffers)" },
    { "<leader>fh", "<cmd>FzfLua help_tags<cr>", desc = "搜尋 Neovim 說明文件" },
    { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "最近開啟過的檔案" },
  },
  opts = {
    -- fzf-lua 預設就會自動偵測並使用你系統裡的 rg 和 fzf
    winopts = {
      height = 0.85,
      width = 0.85,
      preview = {
        layout = "flex", -- 視窗夠寬時左右分割預覽，窄螢幕時上下分割
      },
    },
  },
}

