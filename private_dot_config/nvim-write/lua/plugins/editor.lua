return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<leader>f", group = "[F]ind" },
				{ "<leader>m", group = "[M]arkdown / export" },
				{ "<leader>y", group = "[Y]ank" },
				{ "<leader>u", group = "[U]I toggles" },
			},
		},
	},
	{
		"nvim-mini/mini.nvim",
		lazy = false,
		config = function()
			require("mini.ai").setup({ n_lines = 500 })
			require("mini.icons").setup()

			local statusline = require("mini.statusline")
			statusline.setup({ use_icons = vim.g.have_nerd_font })
		end,
	},
	{
		"folke/snacks.nvim",
		priority = 900,
		lazy = false,
		opts = {
			words = { enabled = true },
			notifier = { enabled = true },
			zen = { enabled = true },
			dashboard = { enabled = false },
			picker = { enabled = false },
			explorer = { enabled = false },
		},
		keys = {
			{
				"<leader>Z",
				function()
					Snacks.zen()
				end,
				desc = "Toggle Zen mode",
			},
		},
		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
					Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
					Snacks.toggle.option("linebreak", { name = "Soft line breaks" }):map("<leader>ul")
					Snacks.toggle.option("cursorline", { name = "Cursor line" }):map("<leader>uc")
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		event = { "BufReadPost", "BufNewFile" },
		build = ":TSUpdate",
		opts = {
			ensure_installed = {
				"markdown",
				"markdown_inline",
			},
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = false },
		},
	},
}
