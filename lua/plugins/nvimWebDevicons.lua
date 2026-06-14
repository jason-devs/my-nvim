local gh = require("util.helpers").gh
if vim.g.have_nerd_font then
	vim.pack.add({ gh("nvim-tree/nvim-web-devicons") })
end

require("nvim-web-devicons").setup({
	strict = true,
	color_icons = false,
	override_by_filename = {
		["Makefile"] = {
			icon = "󰈚",
			name = "Makefile",
		},
		[".env.development"] = {
			icon = "󰌾",
			name = "EnvDevelopment",
		},
		[".env.production"] = {
			icon = "󰌾",
			name = "EnvProduction",
		},
	},

	override_by_extension = {
		["txt"] = {
			icon = "󰈚",
			name = "Txt",
		},
	},
})

-- local function first_available_hl(...)
-- 	for _, name in ipairs({ ... }) do
-- 		local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })
--
-- 		if ok and hl and hl.fg then
-- 			return string.format("#%06x", hl.fg)
-- 		end
-- 	end
--
-- 	return "#ffffff"
-- end

local function update_default_icon()
	require("nvim-web-devicons").set_default_icon(
		"",
		require("util.helpers").first_available_hl("DiagnosticWarn", "Special", "Comment", "Normal"),
		231
	)
end

update_default_icon()

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = update_default_icon,
})
