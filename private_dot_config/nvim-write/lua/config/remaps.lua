-- Keep the most useful modal-editing habits from the main profile.
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down and center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up and center" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next match and center" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous match and center" })

-- System clipboard.
vim.keymap.set({ "n", "v" }, "<leader>y", [[ "+y ]], { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", [[ "+Y ]], { desc = "Yank line to system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", [[ "+p ]], { desc = "Paste from system clipboard" })
vim.keymap.set("n", "<leader>P", [[ "+P ]], { desc = "Paste before from system clipboard" })

vim.keymap.set({ "i", "v" }, "<C-c>", "<Esc>", { desc = "Escape" })

-- toggle wrap / nowrap
vim.keymap.set("n", "<leader>W", ":PencilToggle<CR>")

-- Replace the word under the cursor after showing the substitution.
vim.keymap.set(
	"n",
	"<leader>s",
	[[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
	{ desc = "Search and replace word under cursor" }
)

vim.keymap.set("n", "<leader>cd", ":cd %:p:h<CR>:pwd<CR>", { desc = "Change directory to current file" })
vim.keymap.set("n", "<leader>o", ":ObsidianToday<CR>", { desc = "Open Obsidian daily note" })
vim.keymap.set("n", "<leader>W", ":PencilToggle<CR>", { desc = "Toggle Pencil soft wrapping" })
vim.keymap.set("n", "<leader>z", ":setlocal spell spelllang=en_us<CR>", { desc = "Enable spelling" })

-- Correct the spelling mistake immediately before the cursor.
vim.keymap.set("i", "<C-l>", "<C-g>u<Esc>[s1z=`]a<C-g>u", { desc = "Correct previous spelling mistake" })

-- Clear search highlights without leaving normal mode.
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Export the current buffer with the existing pandoc wrapper.
vim.keymap.set(
	"n",
	"<leader>ms",
	[[ :w<CR>:!bash pandoc-wrapper.sh -o "%"<CR> ]],
	{ noremap = true, silent = true, desc = "Markdown export with pandoc" }
)

-- Copy the current file path.
vim.keymap.set("n", "<leader>yp", function()
	local path = vim.fn.expand("%:p")

	if path == "" then
		return
	end

	vim.fn.setreg("+", path)
	vim.notify("Copied path: " .. path)
end, { desc = "Yank current file path" })
