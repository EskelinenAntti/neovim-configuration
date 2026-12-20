local async = vim.async
local gitsigns = require("gitsigns.actions")

---@param message string
local function notify(message)
	vim.notify("Review: " .. message, vim.log.levels.ERROR)
end

---@async
---@param cwd string
---@param cmd string[]
---@return_overload string stdout
---@return_overload nil, string err
local function run(cwd, cmd)
	local result = async.await(3, vim.system, cmd, { cwd = cwd, text = true })

	-- vim.system takes us to the fast event context, so for API calls we need to wait
	-- to get back to main event loop
	async.await(vim.schedule)

	if result.code ~= 0 then
		local stderr = vim.trim(result.stderr)
		if stderr == "" then
			return nil, table.concat(cmd, " ") .. " exited with code " .. result.code
		end
		return nil, stderr
	end
	return vim.trim(result.stdout)
end

---@async
---@param root string
---@param ref string
---@return_overload string base
---@return_overload nil, string err
local function merge_base(root, ref)
	return run(root, { "git", "merge-base", "HEAD", ref })
end

---@async
---@param root string
---@return_overload string base
---@return_overload nil, string err
local function pr_base(root)
	local oid, err = run(root, { "gh", "pr", "view", "--json", "baseRefOid", "--jq", ".baseRefOid" })
	if not oid or oid == "" then
		return nil, err or "No PR for this branch."
	end
	return merge_base(root, oid)
end

---@async
---@param root string
---@return string? ref
local function default_branch(root)
	local origin_head = run(root, { "git", "symbolic-ref", "refs/remotes/origin/HEAD" })
	local name = origin_head and origin_head:match("^refs/remotes/origin/(.+)$")
	if name then
		return "refs/heads/" .. name
	end
	local ref = run(root, {
		"git",
		"for-each-ref",
		"--count=1",
		"--format=%(refname)",
		"refs/heads/main",
		"refs/heads/master",
	})
	if ref ~= "" then
		return ref
	end
end

---@async
---@param root string
---@return_overload string base
---@return_overload nil, string err
local function branch_base(root)
	local ref = default_branch(root)
	if not ref then
		return nil, "Could not find a local default branch."
	end
	return merge_base(root, ref)
end

---@type table<string, async fun(root: string): base: string?, err: string?>
local bases = {
	pr = pr_base,
	branch = branch_base,
	["local"] = function()
		return "HEAD"
	end,
}

local modes = vim.tbl_keys(bases)
table.sort(modes)

---@async
---@param root string
---@param mode string?
local function review(root, mode)
	local base, err
	if mode then
		base, err = bases[mode](root)
	else
		base = pr_base(root) or branch_base(root) or "HEAD"
	end
	if not base then
		return notify(err)
	end
	local gitsigns_err = async.await(3, gitsigns.change_base, base, true)
	if gitsigns_err then
		return notify(gitsigns_err)
	end
	gitsigns.setqflist("all")
end

vim.api.nvim_create_user_command("Review", function(opts)
	local mode = opts.fargs[1]
	if mode and not bases[mode] then
		return notify("Unknown mode. Use one of " .. table.concat(modes, ", ") .. ".")
	end
	local root = vim.fs.root(0, ".git")
	if not root then
		return notify("Not in a git repo")
	end
	async.run(review, root, mode):raise_on_error()
end, {
	nargs = "?",
	desc = "Review PR, branch, or local changes",
	complete = function(arglead)
		return vim.tbl_filter(function(mode)
			return vim.startswith(mode, arglead)
		end, modes)
	end,
})
