vim.g.mapleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.completeopt = { "menuone", "noselect", "noinsert", "fuzzy", "popup" }
vim.opt.wildoptions:append("fuzzy")
vim.opt.winborder = "rounded"
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.list = true
vim.o.listchars = { tab = "  ", trail = "_", nbsp = "+" }
vim.opt.jumpoptions = "stack"

vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p')
vim.keymap.set("n", "-", "<Plug>(nvim-dir-up)", { desc = "Open parent directory" })

vim.api.nvim_create_autocmd({ "BufHidden", "FocusLost", "WinLeave", "CursorHold" }, {
	callback = function(ev)
		local b = vim.bo[ev.buf]
		if b.buftype == "" and not b.readonly and b.modified and vim.fn.filereadable(ev.file) == 1 then
			vim.api.nvim_buf_call(ev.buf, function()
				vim.cmd("silent lockmarks update")
			end)
		end
	end,
})

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if vim.fn.argc() == 0 and vim.api.nvim_buf_get_name(0) == "" and vim.bo.buftype == "" then
			vim.cmd.edit(vim.fn.fnameescape(vim.fn.getcwd()))
		end
	end,
})

require("vim._core.ui2").enable()

require("github-url")
require("terminal")
require("plugins")
require("tabline")
