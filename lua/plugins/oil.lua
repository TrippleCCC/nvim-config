vim.pack.add({ "https://github.com/stevearc/oil.nvim" })

require("oil").setup()

vim.keymap.set('n', '<leader>e', "<CMD>Oil<CR>", { desc = "Open workspace directory" })
