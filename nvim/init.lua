-- aku
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

--
require 'options'
vim.filetype.add({
	pattern = {
		['.*/*.cls'] = 'apex',
	}
})
-- vim.lsp.enable('lua_ls')
-- vim.lsp.enable('apex_ls')
-- vim.lsp.config('lua_ls')
require 'lazy-bootstrap'
require 'lazy-plugins'
require 'keymaps'
