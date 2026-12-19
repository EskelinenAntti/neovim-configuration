local function commands()
	local items = {}
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
		local provider = client.server_capabilities.executeCommandProvider
		for _, command in ipairs(provider and provider.commands or {}) do
			table.insert(items, { client = client, command = command })
		end
	end
	return items
end

local function run(item)
	if item then
		item.client:exec_cmd({ title = item.command, command = item.command }, { bufnr = 0 })
	end
end

vim.api.nvim_create_user_command("LspCommand", function(opts)
	local name = opts.fargs[1]
	local items = vim.tbl_filter(function(item)
		return not name or item.command == name
	end, commands())
	if #items == 0 then
		vim.notify(
			name and name .. " is not supported by any language server" or "No LSP commands available",
			vim.log.levels.WARN
		)
		return
	end
	if #items == 1 and name then
		run(items[1])
		return
	end
	vim.ui.select(items, {
		prompt = "LSP command",
		format_item = function(item)
			return ("%s (%s)"):format(item.command, item.client.name)
		end,
	}, run)
end, {
	nargs = "?",
	desc = "Run an LSP server command",
	complete = function(arglead)
		local names = vim.tbl_map(function(item)
			return item.command
		end, commands())
		return vim.tbl_filter(function(name)
			return vim.startswith(name, arglead)
		end, vim.list.unique(names))
	end,
})
