local M = {}

local defaults = {
	auto_deploy = false,
}

local opts = {}

--- Run a shell command via toggleterm
local function exec(cmd)
	local ok, term = pcall(require, "toggleterm")
	if ok then
		term.exec(cmd)
	else
		vim.notify("toggleterm not found", vim.log.levels.ERROR)
	end
end

function M.setup(user_opts)
	opts = vim.tbl_deep_extend("force", defaults, user_opts or {})

	local cmd = vim.api.nvim_create_user_command
	cmd("SFDeploy", M.deploy, {})
	cmd("SFRetrieve", M.retrieve, {})
	cmd("SFRun", M.run, {})
	cmd("SFTest", M.run_tests, {})
	cmd("SFTestOne", M.run_this_test, {})
	cmd("SFLog", M.open_log, {})

	local group = vim.api.nvim_create_augroup("sf", { clear = true })

	-- Always set commentstring for apex files
	vim.api.nvim_create_autocmd("FileType", {
		pattern = "apex",
		callback = function()
			vim.bo.commentstring = "// %s"
		end,
		group = group,
	})

	if opts.auto_deploy then
		vim.api.nvim_create_autocmd("BufWritePost", {
			pattern = { "*.cls" },
			callback = M.deploy,
			group = group,
		})
	end
end

function M.deploy()
	exec("sf project deploy start -d " .. vim.fn.expand("%"))
end

function M.retrieve()
	exec("sf project retrieve start -d " .. vim.fn.expand("%"))
end

function M.run()
	exec("sf apex run --file " .. vim.fn.expand("%"))
end

function M.open_log()
	local tmp = vim.fn.tempname() .. ".log"
	vim.fn.system("sf apex log get --number 1 > " .. tmp .. " 2>&1")
	vim.cmd("edit " .. tmp)
end

function M.run_tests()
	exec("sf apex run test --class-names " .. vim.fn.expand("%:t:r") .. " -c -w 5")
end

function M.run_this_test()
	local node = vim.treesitter.get_node()
	if not node then
		vim.notify("No treesitter node at cursor", vim.log.levels.WARN)
		return
	end

	-- Walk up to the method_declaration
	while node and node:type() ~= "method_declaration" do
		node = node:parent()
	end
	if not node then
		vim.notify("Cursor is not inside a method", vim.log.levels.WARN)
		return
	end

	local bufnr = vim.api.nvim_get_current_buf()
	local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype) or vim.bo[bufnr].filetype
	local query = vim.treesitter.query.parse(lang, [[
		(method_declaration
		  (modifiers
		    (annotation
		      (identifier) @anno (#match? @anno "isTest")))
		  name: (identifier) @method)
	]])

	for id, node_or_nodes in query:iter_captures(node, bufnr) do
		if query.captures[id] == "method" then
			local method_node = type(node_or_nodes) == "table" and node_or_nodes[1] or node_or_nodes
			local name = vim.treesitter.get_node_text(method_node, bufnr)
			exec("sf apex run test --tests " .. vim.fn.expand("%:t:r") .. "." .. name .. " -c -w 5")
		end
	end
end

return M
