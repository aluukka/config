-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
	-- require("custom.plugins.sf"),
	require("custom.plugins.lazygit"),
	require("custom.plugins.notes"),

	-- vim.keymap.set("n", "<leader>ff", require("custom.plugins.sf").deploy(), { desc = "deploy" }),
}
