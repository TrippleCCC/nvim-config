vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

require('fzf-lua').setup({
	fzf_opts = {
		-- true, -- Include other defaults
		-- Don't allow multi selection for any of the pickers
		["--no-multi"] = true,
	},
	actions = {
		files = {
			true, -- Include other defaults
			-- Just open the file that is currently highlighted in the picker
			["enter"] = FzfLua.actions.file_edit,
		},
	},
	keymap = {
		fzf = {
			-- Just use tab and shift-tab to navigate results, don't do any selections
			["tab"]       = "down",
			["shift-tab"] = "up",
		}
	},
	buffers = {
		actions = {
			-- Just open the file that is currently highlighted in the picker
			["enter"] = FzfLua.actions.file_edit,
		},
	}

})

vim.keymap.set('n', '<leader>f', FzfLua.files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>b', FzfLua.buffers, { desc = 'Find files' })
