return {
	"OXY2DEV/markview.nvim",
	lazy = false,
	keys = {
		{ "<leader>mr", "<cmd>Markview toggle<CR>", ft = "markdown", desc = "Toggle Markdown rendering" },
	},
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	opts = function()
		return {
			markdown_inline = {
				checkboxes = require("markview.presets").checkboxes.nerd,
			},
		}
	end,
}
