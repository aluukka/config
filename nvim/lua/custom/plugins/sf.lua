return {
	dir = "~/.config/nvim/sf.nvim",
	keys = {
		-- { "<leader>ffs", "<cmd>SFShow<cr>", desc = "Show sf.nvim split" },
		-- { "<leader>ffh", "<cmd>SFHide<cr>", desc = "Hide sf.nvim split" },
		{ "<leader>ft", "<cmd>SFTest<cr>", desc = "Run test class in current buffer" },
		{ "<leader>fo", "<cmd>SFTestOne<cr>", desc = "Run test method in current buffer" },
		{ "<leader>fd", "<cmd>SFDeploy<cr>", desc = "Deploy current buffer to default sf org" },
		{ "<leader>fr", "<cmd>SFRetrieve<cr>", desc = "Retrieve current buffer to default sf org" },
		{ "<leader>fx", "<cmd>SFRun<cr>", desc = "Run current buffer to default sf org" },
		-- { "<leader>sfT", "<cmd>SFDeployTest<cr>", desc = "Deploy and run tests of the current buffer" },
	},
	opts = { auto_deploy = true },
}
