-- Automatically build the rust fuzzy matcher on install or updates
vim.api.nvim_create_autocmd('PackChanged', { callback = function(event)
	local name, kind = event.data.spec.name, event.data.kind
  	if name == 'nvim-treesitter' and (kind == 'install' or kind == "update") then
		vim.cmd("TSUpdate")
  	end
end })

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require('nvim-treesitter').setup({})

require('nvim-treesitter').install({ 
	'rust', 
	'javascript', 
	'zig', 
	'go', 
	'lua', 
	'typescript', 
	'toml', 
	'json'
})

