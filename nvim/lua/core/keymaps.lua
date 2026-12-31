--- keybind settings
local keymap = vim.keymap.set
keymap("", "<Space>", "<Nop>", { noremap = true, silent = true })
--- <ESC>
keymap("i", "jj", "<ESC>")
keymap('t', '<Esc><Esc>', [[<C-\><C-n>]])

--- cancel search highlight
keymap("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>")

-- open init.lua
keymap("n", "<F2>", "<cmd>tabnew<CR><cmd>edit ~/.config/nvim<CR>")
keymap("n", "<leader>g", function() vim.lsp.buf.format() end)
keymap("n", "K", vim.lsp.buf.hover)
keymap("n", "gr", vim.lsp.buf.references)
keymap("n", "gd", vim.lsp.buf.definition)
keymap("n", "gD", vim.lsp.buf.declaration)
keymap("n", "gi", vim.lsp.buf.implementation)
keymap("n", "gt", vim.lsp.buf.type_definition)
keymap("n", "<leader>r", vim.lsp.buf.rename)
keymap("n", "ga", vim.lsp.buf.code_action)
keymap("n", "ge", vim.diagnostic.open_float)
keymap("n", "g]", function() vim.diagnostic.jump({ count = 1, float = true }) end)
keymap("n", "g[", function() vim.diagnostic.jump({ count = -1, float = true }) end)

vim.api.nvim_create_autocmd("FileType", {
    pattern = "qf",
    callback = function(ev)
        keymap("n", "<Esc>", "<cmd>close<CR>", { buffer = ev.buf, silent = true, nowait = true })
    end,
})

-- telescope
local builtin = require('telescope.builtin')
keymap("n", "<leader>ff", builtin.find_files, {})
keymap("n", "<leader>fg", builtin.live_grep, {})
keymap("n", "<leader>fb", builtin.buffers, {})
keymap("n", "<leader>fh", builtin.help_tags, {})

local POSTS_DIR = vim.fn.expand("~/.config/memo/_posts")
keymap("n", "<leader>fr", function()
    builtin.find_files({
        prompt_title = "Find Files: _posts",
        cwd = POSTS_DIR,
        hidden = true,
    })
end, {})
keymap("n", "<leader>fe", function()
    builtin.live_grep({
        prompt_title = "Live Grep: posts",
        search_dirs = { POSTS_DIR },
    })
end, {})
