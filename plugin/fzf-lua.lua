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

local function projectDir()
	return vim.uv.cwd()
end

local function libraryDir()
	return vim.b.library
end

local function directories(cwd)
	fzfLua.fzf_exec("fd --type d --hidden --exclude .git", {
		prompt = "Dirs> ",
		actions = {
			enter = fzfLua.actions.file_edit,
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
	vim.keymap.set("n", prefix .. "f", codePicker(fzfLua.files, cwd), { desc = "Find " .. desc .. " files" })
	vim.keymap.set("n", prefix .. "d", codePicker(directories, cwd), { desc = "Find " .. desc .. " directories" })
	vim.keymap.set("n", prefix .. "/", codePicker(fzfLua.live_grep, cwd), { desc = "Grep " .. desc .. " files" })
	vim.keymap.set(
		"x",
		prefix .. "/",
		codePicker(fzfLua.grep_visual, cwd),
		{ desc = "Grep selection in " .. desc .. " files" }
	)
	vim.keymap.set(
		"n",
		prefix .. "*",
		codePicker(fzfLua.grep_cword, cwd),
		{ desc = "Grep word under cursor in " .. desc .. " files" }
	)
end

codePickers(projectDir, "<leader>f", "project")
codePickers(libraryDir, "<leader>l", "library")

vim.keymap.set("n", "<leader>fb", fzfLua.buffers, { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", fzfLua.help_tags, { desc = "Find help tags" })
vim.keymap.set("n", "<leader>fx", fzfLua.diagnostics_workspace, { desc = "Diagnostics" })
