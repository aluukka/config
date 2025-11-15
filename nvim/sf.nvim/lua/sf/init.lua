local ts_utils = require("nvim-treesitter.ts_utils")
local parsers = require("nvim-treesitter.parsers")

local M = {}
local def_opts = {
	auto_deploy = false,
}

function M.setup(opts)
	local local_opts = {}
	if opts ~= nil then
		for k, v in pairs(opts) do
			local_opts[k] = v
		end
	else
		for k, v in pairs(def_opts) do
			local_opts[k] = v
		end
	end
	-- SF CLI commands
	local user_cmd = vim.api.nvim_create_user_command
	-- user_cmd("SFRun", M.run_file, {})
	user_cmd("SFTest", M.run_tests, {})
	user_cmd("SFTestOne", M.run_this_test, {})
	user_cmd("SFDeploy", M.deploy, {})
	user_cmd("SFRetrieve", M.retrieve, {})
	user_cmd("SFRun", M.run, {})
	-- user_cmd("SFDeployTest", M.deploy_and_test, {})
	if local_opts.auto_deploy == true then
		local sfgroup = vim.api.nvim_create_augroup("sf", { clear = true })
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "apex",
			callback = function()
				vim.bo.commentstring = "// %s"
			end,
		})
		vim.api.nvim_create_autocmd("BufWritePost", {
			pattern = { "*.cls" },
			callback = function()
				if local_opts.auto_deploy == true then
					M.deploy()
				end
			end,
			group = sfgroup,
		})
	end
end

function M.deploy()
	-- local cmd = "sf project deploy start -d " .. vim.fn.expand("%")
	local cmd = "fd " .. vim.fn.expand("%")
	require("toggleterm").exec(cmd)
end

function M.retrieve()
	local cmd = "sf retrieve metadata -d " .. vim.fn.expand("%")
	require("toggleterm").exec(cmd)
end

function M.run_anonymous()
	print("sf.run_anonymous")
end

function M.run()
	local cmd = "sf apex run --file " .. vim.fn.expand("%")
	require("toggleterm").exec(cmd)
end

function M.run_tests()
	local cmd = "sf apex run test --class-names " .. vim.fn.expand("%:t:r") .. " -c -w 5"
	require("toggleterm").exec(cmd)
end

function M.run_this_test()
	-- Get the current node
	local current_node = ts_utils.get_node_at_cursor()

	-- Get the node's type
	while current_node and current_node:type() ~= "method_declaration" do
		current_node = current_node:parent()
	end
	-- local test_name = vim.cm
	local test_class_name = [[
	    (method_declaration 
	      (modifiers
		(annotation
		   (identifier)  @anno (#match? @anno "isTest")
		   ))
	    name: (identifier) @method
	    )
	  ]]
	local bufnr = vim.api.nvim_get_current_buf()
	-- print("cur_buf " .. bufnr)
	local parser = parsers.get_parser()
	local lang = parser:lang()
	-- print("lang is " .. lang)
	local query = vim.treesitter.query.parse(lang, test_class_name)
	if current_node ~= nil then
		-- print("current_node not nil")
		for _, captures, _ in query:iter_matches(current_node, bufnr) do
			local name = vim.treesitter.get_node_text(captures[2], 0)
			local cmd = "sf apex run test --tests " .. vim.fn.expand("%:t:r") .. "." .. name .. " -c -w 5"
			require("toggleterm").exec(cmd)
		end
		-- print("x " .. x[1])
	end
end

function M.get_current_function_name()
	local parser = parsers.get_parser()
	local lang = parser:lang()

	print("lang " .. lang)
end

return M
--vim ts=2
