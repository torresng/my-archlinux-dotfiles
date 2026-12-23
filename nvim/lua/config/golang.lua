-- ==========================================
-- Neovim 0.11+ 原生 LSP 与 Go 配置
-- ==========================================
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
      },
      staticcheck = true,
      gofumpt = true,
    },
  },
})
vim.lsp.enable('gopls')

-- LSP 挂载时的快捷键绑定
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
    end
    map("gd", vim.lsp.buf.definition, "跳转到定义")
    map("gr", vim.lsp.buf.references, "查看所有引用")
    map("gI", vim.lsp.buf.implementation, "跳转到实现")
    map("K", vim.lsp.buf.hover, "悬停文档")
    map("<leader>rn", vim.lsp.buf.rename, "重命名符号")
    map("<leader>ca", vim.lsp.buf.code_action, "代码操作 (Code Action)")
    map("<leader>d", vim.diagnostic.open_float, "查看当前行报错详情")
  end,
})

-- 保存时自动整理 import 并格式化代码
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function(args)
    local clients = vim.lsp.get_clients({ bufnr = args.buf, name = "gopls" })
    for _, client in ipairs(clients) do
      local enc = client.offset_encoding or "utf-16"
      local params = vim.lsp.util.make_range_params(0, enc)
      params.context = { only = { "source.organizeImports" } }

      local res = client:request_sync("textDocument/codeAction", params, 3000, args.buf)
      for _, r in pairs((res and res.result) or {}) do
        if r.edit then
          vim.lsp.util.apply_workspace_edit(r.edit, enc)
        end
      end
    end
    vim.lsp.buf.format({ bufnr = args.buf, async = false })
  end,
})
