-- Global Configurations
vim.g.mapleader = " "

-- Options
vim.o.number = true
vim.o.relativenumber = true
vim.o.ruler = true
vim.o.wrap = false
vim.o.encoding = "utf-8"
vim.o.splitright = true -- Always open splits to the right
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevel = 99
vim.o.foldenable = true
vim.o.signcolumn = "yes"

-- Sane Keymapings 
vim.keymap.set("n", "ge", "G", { desc = "Jump to end of the file" })

-- Sane Commands (Comming from Helix)
-- BC: closes the current buffer
vim.api.nvim_create_user_command(
	'BC',
	function(opts)
		vim.api.nvim_buf_delete(0, { force = false})
	end,
	{ 
		desc = "Closes the current active buffer",
		nargs = 0,
	}
)
vim.cmd("cabbrev bc BC") -- Alias to "bc"

-- BCO: closes all other "non-active" buffers
vim.api.nvim_create_user_command(
	'BCO',
	function(opts)
		local current_buf = vim.api.nvim_get_current_buf()
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.api.nvim_buf_is_valid(buf) and 
			   (vim.bo[buf].buflisted or vim.bo[buf].buftype == "help") 
			   and (buf ~= current_buf) then
				vim.api.nvim_buf_delete(buf, { force = false })
			end
		end
	end,
	{ 
		desc = "Closes all other \"non active\" buffers",
		nargs = 0,
	}
)
vim.cmd("cabbrev bco BCO") -- Alias to "bco"

-- BCA: close all open buffers, including help buffers
vim.api.nvim_create_user_command(
	'BCA',
	function(opts)
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if vim.api.nvim_buf_is_valid(buf) and 
			   (vim.bo[buf].buflisted or vim.bo[buf].buftype == "help") then
				vim.api.nvim_buf_delete(buf, { force = false })
			end
		end
	end,
	{ 
		desc = "Closes all open buffers",
		nargs = 0,
	}
)
vim.cmd("cabbrev bca BCA") -- Alias to "bca"

-- Commenting
vim.keymap.set("n", "<C-c>", "gcc", { remap = true, desc = "Comment line" })
vim.keymap.set("v", "<C-c>", "gcgv", { remap = true, desc = "Comment lines (keeps text selected)" })
