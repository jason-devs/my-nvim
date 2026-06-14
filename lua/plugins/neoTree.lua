-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

local plugins = {
	{ src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = vim.version.range("*") },
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
}

if vim.g.have_nerd_font then
	table.insert(plugins, "https://github.com/nvim-tree/nvim-web-devicons") -- not strictly required, but recommended
end

vim.pack.add(plugins)

vim.keymap.set("n", "<leader>\\", "<Cmd>Neotree toggle<CR>", { desc = "NeoTree reveal", silent = true })

require("neo-tree").setup({
	add_blank_line_at_top = true,
	popup_border_style = "",
	source_selector = {
		winbar = true,
		truncation_character = "...",
		statusline = false,
	},

	close_if_last_window = true,
	enable_cursor_hijack = true,
	default_component_configs = {
		icon = {
			use_filtered_colors = true,
			folder_closed = "",
			folder_open = "",
			folder_empty_open = "-",
			folder_empty = "",
			default = "",
			-- default = "",

			provider = function(icon, node)
				local ok, devicons = pcall(require, "nvim-web-devicons")

				if not ok then
					icon.text = ""
					icon.highlight =
						require("util.helpers").first_available_hl_name("Comment", "DiagnosticError", "Normal")
					return
				end

				local dev_icon, dev_highlight = devicons.get_icon(node.name, nil, { default = false })

				if dev_icon then
					icon.text = dev_icon
					icon.highlight = dev_highlight
				else
					icon.text = ""
					icon.highlight =
						require("util.helpers").first_available_hl_name("Comment", "DiagnosticError", "Normal")
				end
			end,
		},

		indent = {
			with_expanders = true,
			expander_collapsed = "",
			expander_expanded = "",
			expander_highlight = "NeoTreeExpander",
		},

		diagnostics = {
			symbols = {
				hint = "h",
				info = "i",
				warn = "!",
				error = "x",
			},
			highlights = {
				hint = "DiagnosticSignHint",
				info = "DiagnosticSignInfo",
				warn = "DiagnosticSignWarn",
				error = "DiagnosticSignError",
			},
		},

		git_status = {
			symbols = {
				renamed = "r",
				conflict = "!",
				modified = "m",
				untracked = "u",
				deleted = "d",
				unstaged = "*",
				staged = "#",
				ignored = "",
				added = "+",
			},
		},
	},

	filesystem = {
		filtered_items = {
			visible = true, -- when true, they will just be displayed differently than normal items
			hide_dotfiles = false,
			hide_gitignored = false,
			hide_ignored = false, -- hide files that are ignored by other gitignore-like files
			-- other gitignore-like files, in descending order of precedence.
			ignore_files = {
				".neotreeignore",
				".ignore",
				-- ".rgignore"
			},
			hide_hidden = true, -- only works on Windows for hidden files/directories
			hide_by_name = {
				--"node_modules"
			},
			hide_by_pattern = { -- uses glob style patterns
				--"*.meta",
				--"*/src/*/tsconfig.json",
			},
			always_show = { -- remains visible even if other settings would normally hide it
				--".gitignored",
			},
			always_show_by_pattern = { -- uses glob style patterns
				--".env*",
			},
			never_show = { -- remains hidden even if visible is toggled to true, this overrides always_show
				".DS_Store",
				--"thumbs.db"
			},
			never_show_by_pattern = { -- uses glob style patterns
				--".null-ls_*",
			},
		},
	},

	renderers = {
		directory = {
			{ "indent" },
			{ "current_filter" },
			{
				"container",
				content = {
					{ "name", zindex = 10 },
					{
						"symlink_target",
						zindex = 10,
						highlight = "NeoTreeSymbolicLinkTarget",
					},
					{ "clipboard", zindex = 10 },
					{ "diagnostics", errors_only = true, zindex = 20, align = "right", hide_when_expanded = true },
					{ "git_status", zindex = 10, align = "right", hide_when_expanded = true },
					{ "file_size", zindex = 10, align = "right" },
					{ "type", zindex = 10, align = "right" },
					{ "last_modified", zindex = 10, align = "right" },
					{ "created", zindex = 10, align = "right" },
				},
			},
		},

		file = {
			{ "indent" },
			{ "icon" },
			{
				"container",
				content = {
					{
						"name",
						zindex = 10,
					},
					{
						"symlink_target",
						zindex = 10,
						highlight = "NeoTreeSymbolicLinkTarget",
					},
					{ "clipboard", zindex = 10 },
					{ "bufnr", zindex = 10 },
					{ "modified", zindex = 20, align = "right" },
					{ "diagnostics", zindex = 20, align = "right" },
					{ "git_status", zindex = 10, align = "right" },
					{ "file_size", zindex = 10, align = "right" },
					{ "type", zindex = 10, align = "right" },
					{ "last_modified", zindex = 10, align = "right" },
					{ "created", zindex = 10, align = "right" },
				},
			},
		},

		message = {
			{ "indent", with_markers = false },
			{ "name", highlight = "NeoTreeMessage" },
		},

		terminal = {
			{ "indent" },
			{ "icon" },
			{ "name" },
			{ "bufnr" },
		},
	},
})

-- ============================================================================
-- HOW TO CREATE A NEW FILE IN NEO-TREE
-- ============================================================================
--
-- KEYBOARD SHORTCUT (EASIEST METHOD):
-- ============================================================================
--
--   Press the letter "a" while focused on the Neo-tree window
--
--   This will:
--     1. Open a prompt at the bottom of your Neovim
--     2. Ask you for the new file path (relative to current directory)
--     3. Create the file when you press Enter
--     4. Automatically open the new file in a new buffer
--
--
-- USAGE EXAMPLES:
-- ============================================================================
--
--   Example 1: Create a new file in the current directory
--   -----------------------------------------------------
--     Navigate to the directory in the tree
--     Press "a"
--     Type:   newfile.js
--     Press:  Enter
--     Result: Creates newfile.js in the current directory
--
--   Example 2: Create a nested file with directories
--   -------------------------------------------------
--     Press "a"
--     Type:   src/components/Button.tsx
--     Press:  Enter
--     Result: Creates src/ directory, then components/ directory,
--             then Button.tsx file (all parent directories auto-created)
--
--   Example 3: Create a file in a specific directory
--   -------------------------------------------------
--     Press "a"
--     Type:   ./path/to/specific/directory/app.py
--     Press:  Enter
--     Result: Creates the file in that exact location
--
--   Example 4: Cancel file creation
--   -------------------------------
--     Press "a"
--     Press "Esc" or "<C-c>" to cancel
--     Result: No file is created, returns to tree navigation
--
--
-- OTHER RELATED COMMANDS (From the config):
-- ============================================================================
--
--   KEY   | COMMAND              | DESCRIPTION
--   ------|----------------------|---------------------------------------------
--   A     | add_directory        | Create a new directory (folder), not a file
--   c     | copy                 | Copy a file to a new location
--   m     | move                 | Move a file to a new location
--   d     | delete               | Delete the selected file/directory
--   r     | rename               | Rename the selected file/directory
--   T     | trash                | Move file to trash/recycle bin
--   u     | undo                 | Undo the last trash operation
--   x     | cut_to_clipboard     | Cut file for moving
--   y     | copy_to_clipboard    | Copy file for duplicating
--   p     | paste_from_clipboard | Paste the copied/cut file
--   <C-r> | clear_clipboard      | Clear the clipboard
--
--
-- CUSTOMIZING THE "ADD" BEHAVIOR:
-- ============================================================================
--
--   In your Neo-tree setup configuration, you can modify how the "add"
--   command works. Here's the relevant section from the config:
--
--   filesystem = {
--     window = {
--       mappings = {
--         ["a"] = {
--           "add",
--           config = {
--             show_path = "none",    -- Options: "none", "relative", "absolute"
--             -- "none":     Doesn't show path in the prompt
--             -- "relative": Shows the path relative to current directory
--             -- "absolute": Shows the full absolute path
--           }
--         },
--       },
--     },
--   },
--
--   To change the behavior, modify the "show_path" value:
--
--   -- Show relative path when creating files
--   config = { show_path = "relative" }
--
--   -- Show absolute path when creating files
--   config = { show_path = "absolute" }
--
--   -- Don't show any path (default)
--   config = { show_path = "none" }
--
--
-- DIRECTORY CREATION (The "A" command):
-- ============================================================================
--
--   To create a new directory instead of a file:
--
--     Press "A" (capital A, not lowercase a)
--     Type the directory name:   my_new_folder
--     Press Enter
--
--   You can also create nested directories:
--
--     Press "A"
--     Type:   src/components/ui
--     Press:  Enter
--     Result: Creates src/, then components/, then ui/ directories
--
--
-- TIPS AND TRICKS:
-- ============================================================================
--
--   1. Tab Completion:
--      - Press <Tab> while typing in the prompt to auto-complete paths
--      - This helps avoid typos in directory names
--
--   2. Relative vs Absolute Paths:
--      - Relative paths start with ./ or just the filename
--      - Absolute paths start with / (e.g., /home/user/project/file.txt)
--      - Use relative paths for project files (recommended)
--
--   3. Parent Directory Creation:
--      - Neo-tree automatically creates parent directories
--      - No need to run "mkdir -p" separately
--      - Example: "a" then "deeply/nested/path/file.txt" just works
--
--   4. File Extensions:
--      - Always include the file extension
--      - Neo-tree doesn't auto-detect file type
--      - Example: "README.md" not "README"
--
--   5. Space in Filenames:
--      - Use quotes or escape spaces with backslash
--      - Example: "my file.txt" or "my\ file.txt"
--
--   6. Hidden Files:
--      - To create a hidden file, start the name with a dot
--      - Example: ".env.local"
--      - Note: You may need to toggle hidden files visibility with "H"
--
--   7. After Creation:
--      - The file automatically opens in a new buffer
--      - The tree refreshes to show the new file
--      - You can start editing immediately
--
--   8. Error Handling:
--      - If the file already exists, Neo-tree will show an error
--      - Use "r" to rename existing files instead
--      - Use "d" to delete existing files first
--
--
-- WORKFLOW EXAMPLES:
-- ============================================================================
--
--   Workflow 1: Create a new React component
--   -----------------------------------------
--     1. Press "a"
--     2. Type:   src/components/Header.tsx
--     3. Press:  Enter
--     4. Edit the new file
--
--   Workflow 2: Create multiple files in the same directory
--   --------------------------------------------------------
--     1. Navigate to the target directory
--     2. Press "a", type "index.js", Enter
--     3. Close the buffer (optional)
--     4. Navigate back to the tree window
--     5. Press "a", type "styles.css", Enter
--
--   Workflow 3: Create a new file based on an existing one
--   -------------------------------------------------------
--     1. Navigate to existing file
--     2. Press "y" to copy it to clipboard
--     3. Press "a" to create a new file
--     4. Type the new filename
--     5. Press "p" to paste the content into the new file
--
--
-- DEFAULT CONFIGURATION SNIPPET (From the provided config):
-- ============================================================================
--
--   The relevant section from the config you shared:
--
--   ["a"] = {
--     "add",
--     -- some commands may take optional config options,
--     -- see `:h neo-tree-mappings` for details
--     config = {
--       show_path = "none", -- "none", "relative", "absolute"
--     }
--   },
--
--   This mapping is found in the `filesystem.window.mappings` section
--   and is the default behavior for the "add" command.
--
--
-- ADDITIONAL RESOURCES:
-- ============================================================================
--
--   - Get help inside Neo-tree: Press "?" to see all keymaps
--   - Neo-tree documentation: :h neo-tree
--   - Neo-tree mappings help: :h neo-tree-mappings
--   - File actions help: :h neo-tree-file-actions
--
-- ============================================================================
