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

local function directories()
	fzfLua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Directories> ",
		preview = "ls -la --color=always {}",
		actions = {
			enter = fzfLua.actions.file_edit,
			["ctrl-v"] = fzfLua.actions.file_vsplit,
		},
	})
end

vim.keymap.set("n", "<leader>f", fzfLua.files, { desc = "Fuzzy find files" })
vim.keymap.set("n", "<leader>d", directories, { desc = "Fuzzy find directories" })
vim.keymap.set("n", "<leader>b", fzfLua.buffers, { desc = "Fuzzy find buffers" })
vim.keymap.set("n", "<leader>/", fzfLua.live_grep, { desc = "Grep" })
vim.keymap.set("v", "<leader>/", fzfLua.grep_visual, { desc = "Grep selection" })
vim.keymap.set("n", "<leader>*", fzfLua.grep_cword, { desc = "Grep cword" })
