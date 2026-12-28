return {
    "saghen/blink.cmp",
    version = "1.*", -- 下載預編譯版本，免手動編譯 Rust
    opts = {
        keymap = { preset = "enter" }, -- 或 "default"（<C-y> 確認）
        completion = {
            documentation = { auto_show = true, auto_show_delay_ms = 200 },
            accept = { auto_brackets = { enabled = true } }, -- 補全函式時自動加
        },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },
    },
}
