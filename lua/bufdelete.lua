local function switch_away(buf)
	local alt = vim.fn.bufnr("#")
	if alt > 0 and alt ~= buf and vim.fn.buflisted(alt) == 1 then
		vim.cmd.buffer(alt)
	else
		vim.cmd.bprevious()
	end
	if vim.api.nvim_get_current_buf() == buf then
		vim.cmd.enew()
	end
end

local function delete_buffer()
	local buf = vim.api.nvim_get_current_buf()
	for _, win in ipairs(vim.fn.win_findbuf(buf)) do
		vim.api.nvim_win_call(win, function()
			switch_away(buf)
		end)
	end
	if vim.api.nvim_buf_is_valid(buf) then
		vim.cmd.bdelete({ args = { buf }, bang = true })
	end
end

vim.keymap.set("n", "ZB", function()
	delete_buffer()
end, { desc = "Delete buffer, keep window" })
