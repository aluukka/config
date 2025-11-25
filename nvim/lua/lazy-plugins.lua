
require("lazy").setup({
	require("kickstart/plugins/which-key"),
	require('kickstart/plugins/mason'),
	require("kickstart/plugins/treesitter"),
	require('myplugins/color'),
	require('myplugins/mason'),
	require('myplugins/rest'),
	require('myplugins/lspconfig'),
	require("kickstart/plugins/toggleterm"),
	require('myplugins/mini'),
	{ import = "custom.plugins" },
	-- require("custom.plugins.rest"),
	-- vim.lsp.config('lua_ls')
	-- vim.lsp.enable('lua_ls')
	
})
vim.cmd [[colorscheme catppuccin]]
