local function run(command)
	local result = vim.system(command, { cwd = vim.fn.expand("%:p:h"), text = true }):wait()
	if result.code ~= 0 then
		vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
		return
	end
	return vim.trim(result.stdout)
end

local references = {
	repo = function()
		local file = vim.api.nvim_buf_get_name(0)
		local root = vim.fs.root(0, ".git")
		return root and vim.fs.relpath(root, file) or file
	end,
	github = function(opts)
		local lines = ("%d-%d"):format(opts.line1, opts.line2)
		local branch = run({ "git", "branch", "--show-current" })
		return branch
			and run({ "gh", "browse", vim.fn.expand("%:t") .. ":" .. lines, "--branch", branch, "--no-browser" })
	end,
}

vim.api.nvim_create_user_command("Reference", function(opts)
	local reference = references[opts.fargs[1]]
	if not reference then
		vim.notify("Usage: Reference repo|github", vim.log.levels.ERROR)
		return
	end
	local value = reference(opts)
	if value and value ~= "" then
		vim.fn.setreg("+", value)
	end
end, {
	nargs = 1,
	range = true,
	desc = "Copy a reference to the current file",
	complete = function(arglead)
		return vim.tbl_filter(function(name)
			return vim.startswith(name, arglead)
		end, vim.fn.sort(vim.tbl_keys(references)))
	end,
})
