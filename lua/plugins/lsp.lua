local ok_mason, mason = pcall(require, "mason")
if not ok_mason then
  return
end

local ok_mason_lsp, mason_lspconfig = pcall(require, "mason-lspconfig")
if not ok_mason_lsp then
  return
end

mason.setup({
  ui = {
    border = "rounded",
  },
})

mason_lspconfig.setup({
  ensure_installed = { "pyrefly" },
})

-- Neovim 0.11+ 네이티브 LSP 활성화
vim.lsp.enable("pyrefly")

-- LSP Attach 시 버퍼 키맵 설정
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    local snacks = package.loaded["snacks"]

    if snacks and snacks.picker then
      map("gd", function()
        snacks.picker.lsp_definitions()
      end, "Goto Definition")
      map("gr", function()
        snacks.picker.lsp_references()
      end, "Goto References")
      map("gI", function()
        snacks.picker.lsp_implementations()
      end, "Goto Implementation")
      map("<leader>ss", function()
        snacks.picker.lsp_symbols()
      end, "Document Symbols")
    else
      map("gd", vim.lsp.buf.definition, "Goto Definition")
      map("gr", vim.lsp.buf.references, "Goto References")
      map("gI", vim.lsp.buf.implementation, "Goto Implementation")
    end

    map("K", vim.lsp.buf.hover, "Hover Documentation")
    map("<leader>cr", vim.lsp.buf.rename, "Rename Symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
  end,
})
