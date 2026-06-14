local M = {}

local function trim(s)
	return (s:gsub("^%s*(.-)%s*$", "%1"))
end

local function printMessage(message)
	print("From ghostty color scheme:\n")
	print(message)
end

function M.first_available_hl_name(...)
	for _, name in ipairs({ ... }) do
		local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })

		if ok and hl and hl.fg then
			return name
		end
	end

	return "Normal"
end

function M.first_available_hl(...)
	for _, name in ipairs({ ... }) do
		local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name })

		if ok and hl and hl.fg then
			return string.format("#%06x", hl.fg)
		end
	end

	return "#ffffff"
end

function M.gh(repo)
	return "https://github.com/" .. repo
end

function M.write_colorscheme()
	vim.fn.writefile({ vim.g.colors_name }, vim.fn.stdpath("state") .. "/last_colorscheme")
end

function M.reload_ghostty()
	vim.fn.jobstart({
		"osascript",
		"-e",
		'tell application "System Events"',
		"-e",
		'  tell process "Ghostty"',
		"-e",
		'    click menu item "Reload Configuration" of menu "Ghostty" of menu bar item "Ghostty" of menu bar 1',
		"-e",
		"  end tell",
		"-e",
		"end tell",
	}, {
		detach = true,
	})
end

-- HACK: this is the old get color scheme from ghostty config logic -->
function M.getColorScheme(absolutePathToGhosttyConfig)
	printMessage("getting ghostty color theme...")
	-- NOTE: check for any provided path
	if not absolutePathToGhosttyConfig then
		printMessage(
			'no path provided.\nmake sure to pass an absolute path to getColorScheme("/path/to/ghostty-config")'
		)
		return nil
	end
	-- NOTE: check for absolute path
	local isAbsolutePath = absolutePathToGhosttyConfig:find("^/", 1, false)
	if not isAbsolutePath then
		printMessage('you must provide an absolute path, starting with "/"')
		return nil
	end
	local f = assert(io.open(absolutePathToGhosttyConfig, "r"))
	if not f then
		printMessage(
			"could not find your ghostty config. if you need to make one go ahead and do that then add a theme = Foo Bar property that corresponds to a colorscheme you've installed in your NVIM config."
		)
		return nil
	end
	local t = f:read("*all")
	f:close()
	-- NOTE: loop line by line through t and add to an array any line starting with theme
	local lines = {}
	for s in t:gmatch("[^\r\n]+") do
		-- NOTE: trim s
		local trimmed = trim(s)
		-- NOTE: skip comments #
		local isComment = trimmed:find("#", 1, true) == 1
		-- NOTE: skip any not starting with "theme"
		local isNotTheme = trimmed:find("theme", 1, true) ~= 1
		-- NOTE: if matches theme = *** then add to lines
		if isComment or isNotTheme then
			goto continue
		end
		table.insert(lines, s)
		::continue::
	end
	-- NOTE: if nothing in array - exception
	if #lines == 0 then
		printMessage(
			'unable to find entry for "theme" in your Ghostty config.\nmake sure you have "theme = Foo Bar" in your config file.'
		)
		return nil
	end
	-- NOTE: if too many themes in array - exception
	if #lines > 1 then
		printMessage(
			'too many entries for "theme" in your Ghostty config.\nmake sure you have ONE "theme = Foo Bar" in your config file.'
		)
		return nil
	end
	for _, line in ipairs(lines) do
		-- NOTE: parse Foo Bar into kebab case foo-bar
		local result = line:gsub("^theme%s*=%s*", ""):lower():gsub("%s+", "-")
		-- NOTE: return valid string to pass into command OR call vim.cmd.colorscheme()
		local message = "found " .. result
		printMessage(message)
		return result
	end
end

return M
