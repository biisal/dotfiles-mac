return {
	{
		"williamboman/mason.nvim",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup {
				automatic_enable = false,
				ensure_installed = {
					"oxfmt",
					"oxlint",
					"lua_ls",
					"pyright",
					-- "typescript-language-server",
					"vtsls",
					-- "golangci-lint-langserver",
					"gopls",
					"svelte",
					"tailwindcss",
					"cssls",
					"html",
					-- "eslint",
					-- "bashls",
					-- "emmet-language-server",
					"clangd",
					"rust_analyzer",
				},
				handlers = {},
			}
		end,
	},
}
