local function lsp_command()
	local items = {}
	for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
		local provider = client.server_capabilities.executeCommandProvider
		for _, command in ipairs(provider and provider.commands or {}) do
			table.insert(items, { client = client, command = command })
		end
	end
	if #items == 0 then
		vim.notify("No LSP commands available", vim.log.levels.WARN)
		return
	end
	vim.ui.select(items, {
		prompt = "LSP command",
		format_item = function(item)
			return ("%s (%s)"):format(item.command, item.client.name)
		end,
	}, function(item)
		if item then
			item.client:exec_cmd({ title = item.command, command = item.command }, { bufnr = 0 })
		end
	end)
end

vim.api.nvim_create_user_command("LspCommand", lsp_command, { desc = "Run an LSP server command" })
