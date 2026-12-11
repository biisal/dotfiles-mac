return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"saghen/blink.cmp",
		},
		opts = {
			autoformat = true
		},
		config = function()
			local capabilities = require('blink.cmp').get_lsp_capabilities()
			-- Inside your lspconfig config = function() ...
			local otter = require("otter")

			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "html", "javascriptreact", "typescriptreact", "markdown" },
				callback = function()
					-- This looks for javascript and css inside the current file
					-- Parameters: {langs}, diagnostics, completion, format
					otter.activate({ "javascript", "css", "typescript" }, true, true, nil)
				end,
			})

			-- 1. Setup UI & Keymaps (LspAttach)
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					local opts = { buffer = ev.buf, silent = true }
					local client = vim.lsp.get_client_by_id(ev.data.client_id)

					-- Example: Correct way to toggle Inlay Hints if the server supports it
					if client and client:supports_method("textDocument/inlayHint", { bufnr = ev.buf }) then
						vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
					end

					opts.desc = "Smart rename"
					-- vim.keymap.set("n", "gr", vim.lsp.buf.rename, opts)
					vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
					vim.keymap.set('n', '<leader>k', vim.diagnostic.open_float, opts)
					vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
					vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
					vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
					vim.keymap.set('n', 'go', vim.lsp.buf.type_definition, opts)
					vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
					vim.keymap.set('n', 'gs', vim.lsp.buf.signature_help, opts)
					vim.keymap.set('n', '<F2>', vim.lsp.buf.rename, opts)
					vim.keymap.set('n', '<F4>', vim.lsp.buf.code_action, opts)
				end,
			})

			-- 2. Define Servers & Configurations
			local servers = {
				vtsls = {},
				oxlint = {},
				oxfmt = {},
				elmls = {},
				pyright = {},
				rust_analyzer = {
					cmd = { "rustup", "run", "stable", "rust-analyzer" }
				},
				ltex = {
					diagnostics = { disable = { 'missing-fields' } },
				},
				yamlls = {
					settings = {
						yaml = {
							schemas = {
								["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*"
							},
						},
					}
				},
				clangd = {},
				tsserver = {
					cmd = { "typescript-language-server", "--stdio" },
					filetypes = { "typescript", "typescriptreact", "typescript.tsx" },
				},
				hls = {
					settings = {
						haskell = {
							cabalFormattingProvider = "cabalfmt",
							formattingProvider = "ormolu"
						}
					},
					single_file_support = true,
				},

				-- Optimized Go Setup
				gopls = {
					filetypes = { "go", "gomod", "gowork", "gotmpl" },
					settings = {
						gopls = {
							gofumpt = true,
							completeUnimported = true,
							-- Keep analysis minimal to prevent editor lag
							analyses = {
								unusedparams = true,
								useany = true,
								simplifyrange = true,
							},
							codelenses = {
								generate = true,
								test = true,
								tidy = true,
							},
						},
					},
					flags = {
						debounce_text_changes = 150,
					},
				},

				golangci_lint_ls = {
					filetypes = { "go", "gomod" },
				},

				lua_ls = {
					settings = {
						Lua = {
							runtime = { version = 'LuaJIT' },
							workspace = {
								checkThirdParty = false,
								library = {
									'${3rd}/luv/library',
									unpack(vim.api.nvim_get_runtime_file('', true)),
								},
							},
						},
					},
				}
			}

			-- 3. Iterate and Setup using the new Native API
			for name, config in pairs(servers) do
				-- Merge capabilities into the config
				config.capabilities = capabilities

				-- Set the configuration for the server
				-- This replaces lspconfig[name].setup(config)
				vim.lsp.config(name, config)

				-- Enable the server (manages automatic launching/attaching)
				vim.lsp.enable(name)
			end
		end,
	},
}
