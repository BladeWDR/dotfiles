-- Neovide integration.
if vim.g.neovide then
	vim.keymap.set({ "n", "i", "x" }, "<C-S-C>", '"+y', { desc = "Neovide - Copy system clipboard" })
	vim.keymap.set("n", "<C-S-V>", '"+p', { desc = "Neovide - Paste system clipboard" })
	vim.keymap.set("i", "<C-S-V>", "<C-r>+", { desc = "Neovide - Paste system clipboard" })
	vim.keymap.set("x", "<C-S-V>", '"+p', { desc = "Neovide - Paste system clipboard" })

	vim.g.neovide_position_animation_length = 0
	vim.g.neovide_window_animation_length = 0
	vim.g.neovide_cursor_animation_length = 0
	vim.g.neovide_cursor_short_animation_length = 0
	vim.g.neovide_cursor_trail_size = 0
	vim.g.neovide_cursor_animate_in_insert_mode = false
	vim.g.neovide_cursor_animate_command_line = false
	vim.g.neovide_scroll_animation_far_lines = 0
	vim.g.neovide_scroll_animation_length = 0
	vim.g.neovide_cursor_vfx_mode = ""
	vim.g.neovide_cursor_vfx_opacity = 0.0
end

-- Keep the writing profile familiar, but make the buffer prose-friendly.
vim.opt.number = false
vim.opt.relativenumber = false
vim.opt.signcolumn = "no"
vim.opt.mouse = "a"
vim.opt.showmode = false

-- Prose should wrap naturally instead of extending beyond the window.
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.textwidth = 0
vim.opt.colorcolumn = ""

vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.inccommand = "split"
vim.opt.cursorline = true
vim.opt.scrolloff = 5

-- Keep whitespace invisible until it matters.
vim.opt.list = false
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Shared personal spelling dictionary.
vim.opt.spellfile = vim.fn.expand("~/.spell/en.utf-8.add")
vim.opt.spell = true
vim.opt.spelllang = { "en_us" }

-- Add undo breaks after punctuation, which makes prose editing much saner.
vim.keymap.set("i", "!", "!<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", ",", ",<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", ".", ".<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", ":", ":<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", ";", ";<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", "?", "?<C-g>u", { noremap = true, silent = true })
vim.keymap.set("i", "(", "<C-g>u(", { noremap = true, silent = true })
vim.keymap.set("i", ")", ")<C-g>u", { noremap = true, silent = true })

-- A deliberately narrow writing layout, preserved from the coding profile.
vim.keymap.set("n", "<leader>7", function()
	vim.opt_local.columns = 72
	vim.opt_local.textwidth = 72
	vim.opt_local.spell = true
	vim.opt_local.wrap = true
end, { desc = "Set 72-column writing layout" })

-- Move by visual lines in wrapped prose, which feels much better than logical lines.
vim.keymap.set({ "n", "v" }, "j", "gj", { desc = "Move down by screen line" })
vim.keymap.set({ "n", "v" }, "k", "gk", { desc = "Move up by screen line" })
