local M = {}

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
	if run(root, { "git", "rev-parse", "--verify", "--quiet", "refs/remotes/origin/HEAD" }) then
		return "refs/remotes/origin/HEAD"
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
		return nil, "Could not find a default branch."
	end
	return merge_base(root, ref)
end

local function local_base()
	return "HEAD"
end

---@type table<string, async fun(root: string): base: string?, err: string?>
local bases = {
	pr = pr_base,
	branch = branch_base,
	["local"] = local_base,
}

---@param mode string
---@return boolean
local function isValidMode(mode)
	return mode and bases[mode]
end

---@return boolean
local function isGitRepo()
	local root = vim.fs.root(0, ".git")
	return root ~= nil
end

local modes = vim.tbl_keys(bases)
table.sort(modes)

---@async
---@param opts vim.api.keyset.user_command?
---@param root string
---@param mode "pr" | "branch" | "local"
---@return string?
M.base = function(opts, root, mode)
	async
		.run(function()
			local mode = opts.fargs[1]
			if not isValidMode(mode) then
				return notify("Unknown mode. Use one of " .. table.concat(bases, ", ") .. ".")
			end

			if not isGitRepo() then
				return notify("Not in a git repo")
			end

			local base, err
			if mode then
				base, err = bases[mode](root)
			else
				base = pr_base(root) or branch_base(root) or local_base()
			end
			if not base then
				return notify(err)
			end
			return base
		end)
		:raise_on_error()
end

return M
