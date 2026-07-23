
require("lazy").setup({
	require("kickstart/plugins/which-key"),
	require("kickstart/plugins/mason"),
	require("kickstart/plugins/lspconfig"),
	require("kickstart/plugins/treesitter"),
	require('myplugins.treesitter-textobjects'),
	require('myplugins/color'),
	require('myplugins/rest'),
	require("kickstart/plugins/toggleterm"),
	require('myplugins/mini'),
	require('kickstart/plugins/conform'),
	{ import = "custom.plugins" },
})
vim.cmd [[colorscheme catppuccin]]
