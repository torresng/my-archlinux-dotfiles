-- ==========================================
-- Rust: rustaceanvim configuration
-- 需要先裝 rustaceanvim 插件（見 config/pack.lua）同 rust-analyzer（rustup component add rust-analyzer）
-- ==========================================
vim.g.rustaceanvim = {
  server = {
    settings = {
      ["rust-analyzer"] = {
        checkOnSave = true,
        check = { command = "clippy" },
        cargo = {
          allFeatures = true,
        },
      },
    },
  },
}
