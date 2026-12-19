local function run(command, cwd)
	local result = vim.system(command, { cwd = cwd, text = true }):wait()
	if result.code ~= 0 then
		vim.notify(vim.trim(result.stderr), vim.log.levels.ERROR)
		return
	end
	return vim.trim(result.stdout)
end

local function repo_path()
	local file = vim.api.nvim_buf_get_name(0)
	local root = vim.fs.root(0, ".git")
	return root and vim.fs.relpath(root, file) or file, root
end

local references = {
	repo = function()
		return (repo_path())
	end,
	github = function(opts)
		local path, root = repo_path()
		local lines = ("%d-%d"):format(opts.line1, opts.line2)
		local branch = run({ "git", "branch", "--show-current" }, root)
		return branch and run({ "gh", "browse", path .. ":" .. lines, "--branch", branch, "--no-browser" }, root)
	end,
}

local names = vim.fn.sort(vim.tbl_keys(references))

vim.api.nvim_create_user_command("Reference", function(opts)
	local reference = references[opts.fargs[1]]
	if not reference then
		vim.notify("Usage: Reference " .. table.concat(names, "|"), vim.log.levels.ERROR)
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
		end, names)
	end,
})
