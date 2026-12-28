-- ==========================================
-- Neovim 0.11+ Native LSP & Go Configuration
-- ==========================================
vim.lsp.config('gopls', {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        ST1000 = false, -- package comment
        ST1020 = false, -- exported function/method comment
        ST1021 = false, -- exported type comment
        ST1022 = false, -- exported var/const comment
      },
      staticcheck = true,
      gofumpt = true,
      usePlaceholders = true,
    },
  },
})
vim.lsp.enable('gopls')

-- Keymaps when LSP attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
    end
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gr", vim.lsp.buf.references, "View all references")
    map("gI", vim.lsp.buf.implementation, "Go to implementation")
    map("K", vim.lsp.buf.hover, "Hover documentation")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
    map("<leader>d", vim.diagnostic.open_float, "View line diagnostic details")
  end,
})

-- Auto-organize imports and format code on save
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
