vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

vim.lsp.enable("rust_analyzer")


-- Remove default bindings
vim.keymap.del('n', 'gri') -- Removes <leader>s in Normal mode

vim.keymap.set('n', '<leader>r', vim.lsp.buf.rename, { desc = 'Rename' })
vim.keymap.set('n', '<leader>R', vim.lsp.buf.references, { desc = 'References' })
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = 'Go to definition' })

-- Diagnosics config
vim.diagnostic.config({
	virtual_text = true,
	update_in_insert = false,
	underline = true,
})
vim.keymap.set('n', '<leader>D', vim.diagnostic.setqflist, { desc = 'Open diagnosics in quick fix list' })
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Open line diagnostic in popup' })


