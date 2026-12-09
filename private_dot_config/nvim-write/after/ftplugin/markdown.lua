vim.opt_local.spell = true
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true
vim.opt_local.textwidth = 0
vim.opt_local.list = false

if vim.fn.exists(":PencilSoft") == 2 then
	vim.cmd("PencilSoft")
end
