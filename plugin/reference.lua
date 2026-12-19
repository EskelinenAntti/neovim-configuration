local function run(command, cwd)
	local result = vim.system(command, { cwd = cwd, text = true }):wait()
	if result.code ~= 0 then
		vim.notify(vim.trim(result.stderr or ""), vim.log.levels.ERROR)
		return
	end
	return vim.trim(result.stdout or "")
end

local function target()
	local name = vim.api.nvim_buf_get_name(0)
	if vim.bo.filetype ~= "directory" then
		return name, true
	end
	local entry = vim.api.nvim_get_current_line():gsub("/$", "")
	return vim.fs.joinpath(name, entry), false
end

local function repo_path(opts)
	local path, is_file = target()
	local root = vim.fs.root(path, ".git")
	local ref = root and vim.fs.relpath(root, path) or path
	if not is_file then
		return ref, root
	end
	if opts.line1 == opts.line2 then
		return ("%s:%d"):format(ref, opts.line1), root
	end
	return ("%s:%d-%d"):format(ref, opts.line1, opts.line2), root
end

local references = {
	repo = function(opts)
		return (repo_path(opts))
	end,
	github = function(opts)
		local path, root = repo_path(opts)
		local branch = run({ "git", "branch", "--show-current" }, root)
		return branch and run({ "gh", "browse", path, "--branch", branch, "--no-browser" }, root)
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
	desc = "Copy a reference line(s)",
	complete = function(arglead)
		return vim.tbl_filter(function(name)
			return vim.startswith(name, arglead)
		end, names)
	end,
})
