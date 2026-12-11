local M = {}

local theme_dir = vim.fn.stdpath("config") .. "/theme"
local theme_file = theme_dir .. "/current.txt"

local themes = {
	gruber_darker = {
		name = "gruber-darker",
		setup = function() end,
		transparent_background = true
	},
	catppuccin = {
		name = "catppuccin",
		priority = 1000,
		setup = function()
			require("catppuccin").setup({
				flavor = "macchiato", -- latte, frappe, macchiato, mocha
				transparent_background = true,
			})
		end
	},
	tokyonight = {
		name = "tokyonight-night",
		setup = function()
			require("tokyonight").setup({
				style = "night",
				styles = { comments = { italic = true } },
				transparent = true,
			})
		end,
	},
	one_monokai = {
		name = "one_monokai",
		setup = function()
			require("one_monokai").setup({
				transparent = true,
			})
		end,
	},
	vesper = {
		name = "vesper",
		setup = function() end,
	},
	gruvbox = {
		name = "gruvbox",
		setup = function()
			require("gruvbox").setup({
				transparent_mode = true, -- matches your other themes
			})
		end,
	},
	blackhole = {
		name = "blackhole",
		priority = 1000,
		setup = function()
			require("blackhole").setup({
				transparent = true,
			})
		end,
	},
	principia = {
		name = "principia",
		setup = function() end,
	},
}

local function save(name)
	vim.fn.mkdir(theme_dir, "p")
	local file = io.open(theme_file, "w")
	if file then
		file:write(name)
		file:close()
	end
end

local function load_saved()
	local file = io.open(theme_file, "r")
	if file then
		local name = file:read("*l")
		file:close()
		if name and themes[name] then
			return name
		end
	end
	return "gruber_darker"
end

function M.set(name)
	if not themes[name] then
		vim.notify("Unknown theme: " .. name, vim.log.levels.ERROR)
		return
	end

	local theme = themes[name]
	pcall(theme.setup)
	pcall(vim.cmd.colorscheme, theme.name)
	-- apply_overrides()
	save(name)
	vim.notify("Theme: " .. name)
end

M.set(load_saved())

vim.api.nvim_create_user_command("ThemeSet", function(opts)
	M.set(opts.args)
end, {
	nargs = 1,
	complete = function()
		return vim.tbl_keys(themes)
	end,
})

return M
