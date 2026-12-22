vim.pack.add({ "https://github.com/OXY2DEV/markview.nvim" })

require("markview").setup({
	preview = {
		modes = { "n", "no", "c", "i" },
		hybrid_modes = { "n", "i" },
	},
})
