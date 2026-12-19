vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

local fzf_lua = require("fzf-lua")

fzf_lua.setup({
	winopts = {
		preview = {
			layout = "vertical",
		},
	},
	keymap = {
		fzf = {
			["alt-a"] = "select-all+accept",
		},
	},
})

fzf_lua.register_ui_select()

local function directories()
	fzf_lua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Dirs> ",
		actions = {
			enter = fzf_lua.actions.file_edit,
		},
	})
end

vim.keymap.set("n", "<leader>ff", fzf_lua.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fd", directories, { desc = "Find directories" })
vim.keymap.set("n", "<leader>fb", fzf_lua.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>f/", fzf_lua.live_grep, { desc = "Grep" })
vim.keymap.set("x", "<leader>f/", fzf_lua.grep_visual, { desc = "Grep selection" })
vim.keymap.set("n", "<leader>f*", fzf_lua.grep_cword, { desc = "Grep word under cursor" })
vim.keymap.set("n", "<leader>fh", fzf_lua.help_tags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fg", fzf_lua.git_status, { desc = "Changed files" })
