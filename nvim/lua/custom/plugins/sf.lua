return {
	dir = "~/.config/nvim/sf.nvim",
	keys = {
		{ "<leader>ffs", "<cmd>SFShow<cr>", desc = "Show sf.nvim split" },
		{ "<leader>ffh", "<cmd>SFHide<cr>", desc = "Hide sf.nvim split" },
		{ "<leader>fft", "<cmd>SFTest<cr>", desc = "Run test class in current buffer" },
		{ "<leader>ffo", "<cmd>SFTestOne<cr>", desc = "Run test method in current buffer" },
		{ "<leader>ffd", "<cmd>SFDeploy<cr>", desc = "Deploy current buffer to default sf org" },
		{ "<leader>ffr", "<cmd>SFRetrieve<cr>", desc = "Retrieve current buffer to default sf org" },
		{ "<leader>ffx", "<cmd>SFRun<cr>", desc = "Run current buffer to default sf org" },
		-- { "<leader>sfT", "<cmd>SFDeployTest<cr>", desc = "Deploy and run tests of the current buffer" },
	},
	opts = { auto_deploy = true },
}
