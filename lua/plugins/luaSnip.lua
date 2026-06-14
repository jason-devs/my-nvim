local gh = require("util.helpers").gh
vim.pack.add({ { src = gh("L3MON4D3/LuaSnip"), version = vim.version.range("2.*") } })
require("luasnip").setup({})
require("luasnip.loaders.from_snipmate").lazy_load({
	paths = {
		vim.fn.stdpath("config") .. "/lua/config/snippets",
	},
})
