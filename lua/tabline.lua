local function label(buf)
	local name = vim.api.nvim_buf_get_name(buf)
	if vim.bo[buf].buftype == "terminal" then
		local cmd = name:match("^term://.-//%d+:(%S+)")
		if cmd then
			return vim.fs.basename(cmd)
		end

		return vim.fs.basename(name)
	end

	local tail = name:match("([^/]+)/?$")
	if not tail then
		return "[No Name]"
	end
	return tail
end

function _G.Tabline()
	local current = vim.api.nvim_get_current_tabpage()
	local parts = {}
	for i, tab in ipairs(vim.api.nvim_list_tabpages()) do
		local buf = vim.api.nvim_win_get_buf(vim.api.nvim_tabpage_get_win(tab))
		local hl, left_padding
		if tab == current then
			hl = "%#TabLineSel#"
		else
			hl = "%#TabLine#"
		end
		if i == 1 then
			left_padding = ""
		else
			left_padding = " "
		end
		parts[i] = hl .. left_padding .. label(buf) .. " "
	end
	return table.concat(parts) .. "%#TabLineFill#"
end

vim.o.tabline = "%!v:lua.Tabline()"
