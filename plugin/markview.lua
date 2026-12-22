vim.pack.add({ "https://github.com/OXY2DEV/markview.nvim" })

local headings = {}
for level = 1, 6 do
	headings["heading_" .. level] = { icon = "" }
end

require("markview").setup({
	preview = {
		modes = { "n", "no", "c", "i" },
		hybrid_modes = { "n", "i" },
	},
	markdown = {
		headings = headings,
	},
})
