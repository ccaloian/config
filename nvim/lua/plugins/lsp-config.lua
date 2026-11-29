return {
	{
		"williamboman/mason.nvim",
		config = true,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
		},
		config = function()
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-- Apply completion capabilities to all language servers.
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- Per-server overrides (defaults come from nvim-lspconfig automatically).
			vim.lsp.config("basedpyright", {
				settings = {
					basedpyright = {
						analysis = {
							typeCheckingMode = "standard", -- 'off' if it's too noisy
							autoImportCompletions = true,
							diagnosticMode = "openFilesOnly",
						},
					},
				},
			})

			vim.lsp.config("ruff", {
				cmd = { "ruff", "server", "--preview" },
			})

			-- Enable all configured language servers.
			vim.lsp.enable({
				"bashls",
				"gopls",
				"lua_ls",
				"basedpyright",
				"ruff",
				"rust_analyzer",
				"taplo",
				"yamlls",
				"zls",
			})

			-- Set LSP keymaps only in buffers with an attached language server.
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					local opts = function(desc)
						return { buffer = ev.buf, desc = desc }
					end

					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("[K] Hover documentation"))
					vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts("[G]o to [D]efinition"))
					vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts("[G]o to [I]mplementation"))
					vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts("[G]o to [R]eferences"))
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("[R]e[N]ame"))
					vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts("[C]ode [A]ction"))
				end,
			})
		end,
	},
}
