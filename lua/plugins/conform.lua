local gh = require("util.helpers").gh
vim.pack.add({ gh("stevearc/conform.nvim") })
require("conform").setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		-- You can specify filetypes to autoformat on save here:
		local enabled_filetypes = {
			lua = true,
			python = true,
			c = true,
			cpp = true,
			javascript = true,
			typescript = true,
			javascriptreact = true,
			typescriptreact = true,
			json = true,
			html = true,
			css = true,
			scss = true,
			sh = true,
			bash = true,
			yaml = true,
			markdown = true,
			sql = true,
		}
		if enabled_filetypes[vim.bo[bufnr].filetype] then
			return { timeout_ms = 5000 }
		else
			return nil
		end
	end,
	default_format_opts = {
		lsp_format = "never", -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
	},
	-- You can also specify external formatters in here.
	formatters_by_ft = {
		lua = { "stylua" },

		python = { "isort", "black" },

		c = { "clang-format" },
		cpp = { "clang-format" },

		sh = { "shfmt" },
		bash = { "shfmt" },

		javascript = { "prettierd", stop_after_first = true },
		javascriptreact = { "prettierd", stop_after_first = true },

		typescript = { "prettierd", stop_after_first = true },
		typescriptreact = { "prettierd", stop_after_first = true },

		json = { "prettierd", stop_after_first = true },
		html = { "prettierd", stop_after_first = true },
		css = { "prettierd", stop_after_first = true },
		scss = { "prettierd", stop_after_first = true },

		markdown = { "mdformat" },

		yaml = { "prettierd", stop_after_first = true },

		sql = { "pg_format", stop_after_first = true },
	},
})

vim.keymap.set({ "n", "v" }, "<leader>f", function()
	require("conform").format({ async = true })
end, { desc = "[F]ormat buffer" })
