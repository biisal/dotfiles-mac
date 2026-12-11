return {
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			indent = {
				char = "▏", -- You can change this to "│" or "┆"
			},
			scope = {
				enabled = true,
				show_start = true, -- Highlights the line for the current scope
				show_end = false,
			},
		},
	},
}
