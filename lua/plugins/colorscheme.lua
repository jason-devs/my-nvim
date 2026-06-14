local gh = require("util.helpers").gh
vim.pack.add({ gh("rktjmp/lush.nvim") })
vim.pack.add({ gh("catppuccin/nvim") })
require("catppuccin").setup({
	no_italic = true,
})
vim.pack.add({ gh("folke/tokyonight.nvim") })
vim.pack.add({ gh("rose-pine/neovim") })
---@diagnostic disable-next-line: missing-fields
require("rose-pine").setup({
	extend_background_behind_borders = true,
	styles = {
		transparency = true,
		italic = false,
	},
	groups = {
		border = "muted",
		link = "iris",
		panel = "surface",

		error = "love",
		hint = "iris",
		info = "foam",
		note = "pine",
		todo = "rose",
		warn = "gold",

		git_add = "foam",
		git_change = "rose",
		git_delete = "love",
		git_dirty = "rose",
		git_ignore = "muted",
		git_merge = "iris",
		git_rename = "pine",
		git_stage = "iris",
		git_text = "rose",
		git_untracked = "subtle",

		h1 = "iris",
		h2 = "foam",
		h3 = "rose",
		h4 = "gold",
		h5 = "pine",
		h6 = "foam",
	},
})
vim.pack.add({ gh("scottmckendry/cyberdream.nvim") })
vim.pack.add({ gh("shaunsingh/nord.nvim") })
vim.pack.add({ gh("rebelot/kanagawa.nvim") })
---@diagnostic disable-next-line: missing-fields
require("kanagawa").setup({
	keywordStyle = { italic = false },
	colors = {
		theme = {
			all = {
				ui = {
					bg_gutter = "none",
				},
			},
		},
	},
})

vim.pack.add({ gh("ntk148v/habamax.nvim") })
