return {
   {
      "neovim/nvim-lspconfig",
      event = { 'BufReadPre', 'BufNewFile' },
      config = function()
         local group = vim.api.nvim_create_augroup("LspDocumentHighlight", { clear = true })
         vim.lsp.config("*", {
            capabilities = require("cmp_nvim_lsp").default_capabilities(),
            on_attach = function(client, buffer)
               if not client:supports_method("textDocument/documentHighlight", buffer) then
                  return
               end
               vim.api.nvim_clear_autocmds({ group = group, buffer = buffer })
               vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                  group = group,
                  buffer = buffer,
                  callback = vim.lsp.buf.document_highlight,
               })
               vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                  group = group,
                  buffer = buffer,
                  callback = vim.lsp.buf.clear_references,
               })
            end,
         })
         vim.lsp.enable("gopls")
      end,
   },
   {
      "mason-org/mason.nvim",
      cmd = "Mason",
      build = ":MasonUpdate",
      config = function()
         require("mason").setup({
            ui = {
               icons = {
                  package_installed = "✓",
                  package_pending = "➜",
                  package_uninstalled = "✗",
               }
            }
         })
      end,
   },
   {
      "mason-org/mason-lspconfig.nvim",
      opts = {},
      dependencies = {
         { "mason-org/mason.nvim", opts = {} },
         "neovim/nvim-lspconfig",
      },
      config = true,
   },
   { "j-hui/fidget.nvim", opts = {} },
}
