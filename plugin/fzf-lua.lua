vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

local fzfLua = require("fzf-lua")

fzfLua.setup({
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

fzfLua.register_ui_select()

local function directories()
	fzfLua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Dirs> ",
		actions = {
			enter = fzfLua.actions.file_edit,
		},
	})
end

vim.keymap.set("n", "<leader>ff", fzfLua.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fd", directories, { desc = "Find directories" })
vim.keymap.set("n", "<leader>fb", fzfLua.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>f/", fzfLua.live_grep, { desc = "Grep" })
vim.keymap.set("x", "<leader>f/", fzfLua.grep_visual, { desc = "Grep selection" })
vim.keymap.set("n", "<leader>f*", fzfLua.grep_cword, { desc = "Grep word under cursor" })
vim.keymap.set("n", "<leader>fh", fzfLua.help_tags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fg", fzfLua.git_status, { desc = "Changed files" })
