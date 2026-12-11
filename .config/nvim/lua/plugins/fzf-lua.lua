return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {},
	config = function(_, opts)
		local fzf = require("fzf-lua")
		fzf.setup(opts)

		local map = vim.keymap.set

		map("n", "<leader>fr", fzf.live_grep, { desc = "Find text" })
		map("n", "<leader>ff", function() fzf.files({ previewer = false }) end, { desc = "Find files" })
		map("n", "<leader>fb", fzf.buffers, { desc = "Find buffers" })
		map("n", "<C-p>", function()
			fzf.files({ fd_opts = "--type f --hidden --no-ignore", previewer = false })
		end, { desc = "Find all files" })

		map("n", "<leader>cs", fzf.colorschemes, { desc = "Colorschemes" })
		map("n", "<leader>dd", fzf.diagnostics_workspace, { desc = "Workspace diagnostics" })
		map("n", "<leader>db", fzf.diagnostics_document, { desc = "Buffer diagnostics" })
	end,
}
