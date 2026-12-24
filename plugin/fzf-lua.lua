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

local function projectDir()
	return vim.uv.cwd()
end

local function libraryDir()
	return vim.b.library
end

local function directories(cwd)
	fzf_lua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Dirs> ",
		actions = {
			enter = fzf_lua.actions.file_edit,
		},
		cwd = cwd,
	})
end

local function codePicker(codePicker, cwd)
	return function()
		codePicker({ cwd = cwd() })
	end
end

local function codePickers(cwd, prefix, desc)
	vim.keymap.set("n", prefix .. "f", codePicker(fzf_lua.files, cwd), { desc = "Find " .. desc .. " files" })
	vim.keymap.set("n", prefix .. "d", codePicker(directories, cwd), { desc = "Find " .. desc .. " directories" })
	vim.keymap.set("n", prefix .. "/", codePicker(fzf_lua.live_grep, cwd), { desc = "Grep " .. desc .. " files" })
	vim.keymap.set("x", prefix .. "/", codePicker(fzf_lua.grep_visual, cwd), { desc = "Grep selection in " .. desc .. " files" })
	vim.keymap.set("n", prefix .. "*", codePicker(fzf_lua.grep_cword, cwd), { desc = "Grep word under cursor in " .. desc .. " files"})
end

codePickers(projectDir, "<leader>f", "project")
codePickers(libraryDir, "<leader>l", "library")

vim.keymap.set("n", "<leader>fb", fzf_lua.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", fzf_lua.help_tags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fg", fzf_lua.git_status, { desc = "Changed files" })
