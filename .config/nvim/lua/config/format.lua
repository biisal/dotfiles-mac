local M = {}

local format_dir = vim.fn.stdpath("config") .. "/format"
local format_file = format_dir .. "/enabled.txt"

local function save(enabled)
	vim.fn.mkdir(format_dir, "p")
	local file = io.open(format_file, "w")
	if file then
		file:write(enabled and "true" or "false")
		file:close()
	end
end

local function load()
	local file = io.open(format_file, "r")
	if file then
		local val = file:read("*l")
		file:close()
		return val == "true"
	end
	return true -- default
end

vim.g.auto_format_enabled = load()

function M.toggle()
	vim.g.auto_format_enabled = not vim.g.auto_format_enabled
	save(vim.g.auto_format_enabled)
	local status = vim.g.auto_format_enabled and "enabled" or "disabled"
	vim.notify("Auto-format on save " .. status, vim.log.levels.INFO)
end

vim.api.nvim_create_user_command("FormatToggle", M.toggle, {})


local function formatJSON()
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	local input = table.concat(lines, "\n")

	local result = vim.system({ "jq", "." }, {
		stdin = input,
		text = true,
	}):wait()

	if result.code == 0 then
		local formatted = vim.split(result.stdout, "\n", { trimempty = true })
		vim.api.nvim_buf_set_lines(0, 0, -1, false, formatted)
	else
		vim.notify("JSON syntax error: " .. result.stderr, vim.log.levels.ERROR)
	end
end

local function formatSQL()
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	local input = table.concat(lines, "\n")

	local result = vim.system({ "sql-formatter", "--config", "{\"keywordCase\": \"upper\"}" }, {
		stdin = input
	}):wait()
	--
	if result.code == 0 then
		local formatted = vim.split(result.stdout, "\n", { trimempty = true })
		vim.api.nvim_buf_set_lines(0, 0, -1, false, formatted)
	else
		vim.notify("SQL syntax error: " .. result.stderr, vim.log.levels.ERROR)
	end
end

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function()
		if not vim.g.auto_format_enabled then
			return
		end
		if vim.bo.filetype == "json" then
			return formatJSON()
		end
		if vim.bo.filetype == "sql" then
			return formatSQL()
		end

		if vim.bo.filetype == "go" then
			vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" } }, apply = true })
		end
		vim.lsp.buf.format()
	end,
})

return M
