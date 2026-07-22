local telescope = require("telescope")
vim.diagnostic.config({
	virtual_lines = { only_current_line = true },
	virtual_text = false,
})

vim.api.nvim_create_autocmd("User", {
	pattern = { "TelescopePreviewerLoaded" },
	callback = function()
		vim.api.nvim_set_option_value("number", true, { scope = "local" })
	end,
})

require("outline").setup({})

local function insert_note_title()
	if vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] == "---" then
		vim.notify("Front matter already exists", vim.log.levels.INFO)
		return
	end

	local view = vim.fn.winsaveview()
	local title = vim.fn.expand("%:t:r")
	vim.api.nvim_buf_set_lines(0, 0, 0, false, { "---", "title: " .. title, "---", "" })
	view.lnum = view.lnum + 4
	vim.fn.winrestview(view)
end

vim.keymap.set("n", "<leader>T", insert_note_title, { desc = "Insert note title" })
