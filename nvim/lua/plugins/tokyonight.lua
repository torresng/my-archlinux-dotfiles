return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      -- 四種風格：storm / moon / night / day
      -- night 最深（最接近圖裡的深藍紫黑底）
      style = "night",
      transparent = true, -- 如果想吃 Kitty 的透明度，改成 true

      -- 微調色票，把黃色跟橘紅拉亮來呼應 Zellij / 邊框
      --on_colors = function(colors)
      --  colors.yellow = "#f7ca18"
      --  colors.orange = "#ff7a66"
      --  -- 稍微壓暗背景讓對比更俐落（選用）
      --  colors.bg = "#16161e"
      --end,

      -- 調整游標行、邊框或狀態列細節
      --on_highlights = function(hl, c)
      --  hl.LineNr = { fg = "#565f89" }
      --  hl.CursorLineNr = { fg = "#f7ca18", bold = true } -- 當前行號改亮黃
      --end,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd([[colorscheme tokyonight]])
    end,
  },
}
