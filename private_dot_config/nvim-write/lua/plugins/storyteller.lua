return {
	"AlejandroGomezFrieiro/storyteller.nvim",
	lazy = false,
	dependencies = {
		"MunifTanjim/nui.nvim",
	},
	config = function()
		require("storyteller").setup()
	end,
}
