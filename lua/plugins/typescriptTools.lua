local gh = require("util.helpers").gh
vim.pack.add({ gh("pmizio/typescript-tools.nvim") })
require("typescript-tools").setup({
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
})
