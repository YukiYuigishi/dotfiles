return {
      "hrsh7th/nvim-cmp",
      dependencies = {
         "hrsh7th/cmp-nvim-lsp",
         "hrsh7th/cmp-buffer",
         "hrsh7th/cmp-path",
         "hrsh7th/cmp-cmdline",
         "petertriho/cmp-git",
         "nvim-lua/plenary.nvim",
      },

      config = function()
         local cmp = require('cmp')
         cmp.setup({
            snippet = {
               expand = function(args)
                  vim.snippet.expand(args.body)
               end,
            },
            mapping = cmp.mapping.preset.insert({
               ['<C-b>'] = cmp.mapping.scroll_docs(-4),
               ['<C-f>'] = cmp.mapping.scroll_docs(4),
               ['<C-Space>'] = cmp.mapping.complete(),
               ['<C-e>'] = cmp.mapping.abort(),
               ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
            }),
            sources = cmp.config.sources({
               { name = 'nvim_lsp' },
            }, {
               { name = 'buffer' }
            })
         })
         -- Set configuration for specific filetype.
         require("cmp_git").setup()
         cmp.setup.filetype('gitcommit', {
            sources = cmp.config.sources({
               { name = 'git' },
            }, {
               { name = 'buffer' },
            })
         })

         cmp.setup.cmdline({ '/', '?' }, {
            mapping = cmp.mapping.preset.cmdline(),
            sources = {
               { name = 'buffer' }
            }
         })

         cmp.setup.cmdline(':', {
            mapping = cmp.mapping.preset.cmdline(),
            sources = cmp.config.sources({
               { name = 'path' }
            }, {
               { name = 'cmdline' }
            })
         })
      end

}
