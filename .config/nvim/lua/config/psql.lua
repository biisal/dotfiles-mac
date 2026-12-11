local M = {}

-- Connection: override with $PSQL_URL, else local docker defaults
local function conn()
	return vim.env.PSQL_URL or "postgresql://postgres:postgres@localhost:5432/postgres"
end

-- output goes next to the sql file: foo.sql -> foo.out (unnamed buffer -> cwd/psql.out)
local function outfile_path()
	local name = vim.api.nvim_buf_get_name(0)
	if name == "" then return vim.fn.getcwd() .. "/psql.out" end
	return vim.fn.fnamemodify(name, ":r") .. ".out"
end

local function get_visual()
	local s, e = vim.fn.getpos("'<"), vim.fn.getpos("'>")
	local lines = vim.fn.getline(s[2], e[2])
	if #lines == 0 then return "" end
	local mode = vim.fn.visualmode()
	if mode == "v" then
		lines[#lines] = string.sub(lines[#lines], 1, e[3])
		lines[1] = string.sub(lines[1], s[3])
	end
	return table.concat(lines, "\n")
end

function M.run_visual()
	-- leave visual mode so '< and '> are set
	vim.cmd("normal! \27")
	local sql = get_visual()
	local outfile = outfile_path()
	if sql:match("^%s*$") then
		return vim.notify("psql: empty selection", vim.log.levels.WARN)
	end
	local out = vim.fn.system({ "psql", conn(), "-X", "-f", "-" }, sql)
	vim.fn.writefile(vim.split(out, "\n"), outfile)

	-- show/refresh the output file in a split
	local buf = vim.fn.bufnr(outfile)
	local win = buf ~= -1 and vim.fn.bufwinid(buf) or -1
	if win ~= -1 then
		vim.api.nvim_win_call(win, function() vim.cmd("edit!") end)
	else
		local cur = vim.api.nvim_get_current_win()
		vim.cmd("botright split " .. vim.fn.fnameescape(outfile))
		vim.bo.readonly = false
		vim.api.nvim_set_current_win(cur)
	end
end

return M
