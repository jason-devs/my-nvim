do
	vim.loader.enable()

	vim.g.mapleader = " "
	vim.g.maplocalleader = " "
	vim.g.have_nerd_font = true
	vim.g.default_color_scheme = "kanagawa-dragon"
	vim.g.mapleader = " "
	vim.lsp.log.set_level("error")

	require("plugins")
	require("config.options")
	require("config.keymaps")
	require("config.diagnostics")
	require("config.autocmds")

	local path = vim.fn.stdpath("state") .. "/last_colorscheme"

	if vim.uv.fs_stat(path) then
		local theme = vim.fn.readfile(path)[1]

		if theme and theme ~= "" then
			pcall(vim.cmd.colorscheme, theme)
		else
			vim.cmd.colorscheme(vim.g.default_color_scheme)
		end
	else
		vim.cmd.colorscheme(vim.g.default_color_scheme)
	end
end
