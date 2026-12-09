vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("nvim-write-highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Use Pencil's soft wrapping for Markdown manuscripts.
vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("nvim-write-markdown", { clear = true }),
	pattern = { "*.md", "*.markdown", "*.txt" },
	callback = function(event)
		if vim.b.pencil_loaded then
			return
		end

		vim.b.pencil_loaded = true

		if event.match:match("%.md$") or event.match:match("%.markdown$") then
			vim.cmd("PencilSoft")
		end
	end,
})
