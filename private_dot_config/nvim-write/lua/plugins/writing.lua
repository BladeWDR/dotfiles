return {
	{
		"preservim/vim-pencil",
		ft = { "markdown", "markdown.pandoc", "text", "gitcommit", "mail" },
		init = function()
			vim.g["pencil#wl"] = 72
			vim.g["pencil#stl"] = 0
		end,
	},
	{
		"yousefakbar/toc.nvim",
		ft = { "markdown", "markdown.pandoc" },
		keys = {
			{ "<leader>O", "<CMD>Toc<CR>", desc = "Table of contents" },
		},
		opts = {},
	},
	{
		"yousefhadder/markdown-plus.nvim",
		ft = "markdown",
		opts = {},
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		ft = "markdown",
		opts = {},
	},
	{
		"folke/twilight.nvim",
		cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
		opts = {},
		keys = {
			{ "<leader>ut", "<CMD>Twilight<CR>", desc = "Toggle Twilight" },
		},
	},
	{
		"nvim-telescope/telescope.nvim",
		event = "VimEnter",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
		},
		config = function()
			require("telescope").setup({
				defaults = {
					file_ignore_patterns = {
						".git/",
					},
				},
			})

			pcall(require("telescope").load_extension, "fzf")

			local builtin = require("telescope.builtin")

			vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help" })
		end,
	},
}
