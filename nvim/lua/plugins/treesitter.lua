return {
	--nvim-treesitter syntax highlighting
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			-- Set .mdx files to use markdown filetype
			vim.cmd([[
        autocmd BufRead,BufNewFile *.mdx set filetype=markdown
      ]])

			-- The pinned nvim-treesitter directive for fenced code blocks breaks on Neovim 0.12.
			if vim.fn.has("nvim-0.12") == 1 then
				local query = vim.env.VIMRUNTIME .. "/queries/markdown/injections.scm"
				vim.treesitter.query.set("markdown", "injections", table.concat(vim.fn.readfile(query), "\n"))
			end

			local config = require("nvim-treesitter.configs")
			config.setup({
				ensure_installed = {
					"latex",
					"c",
					"cpp",
					"lua",
					"vim",
					"vimdoc",
					"query",
					"javascript",
					"typescript",
					"tsx",
					"html",
					"python",
					"rust",
					"css",
					"dockerfile",
					"go",
					"json",
					"markdown",
					"ruby",
					"sql",
					"yaml",
				},
				auto_install = true,
				highlight = { enable = true },
				indent = { enable = true },
			})
		end,
	},
}
