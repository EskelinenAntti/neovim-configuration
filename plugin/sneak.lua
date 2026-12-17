vim.g["sneak#label"] = 1
vim.g["sneak#use_ic_scs"] = 1

local function highlight()
	vim.api.nvim_set_hl(0, "Sneak", { link = "Search" })
	vim.api.nvim_set_hl(0, "SneakCurrent", { link = "CurSearch" })
end

highlight()
vim.api.nvim_create_autocmd("ColorScheme", { callback = highlight })

vim.pack.add({ "https://github.com/justinmk/vim-sneak" })
