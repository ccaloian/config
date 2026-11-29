return {
	{
		"olimorris/codecompanion.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {
			adapters = {
				acp = {
					codex = function()
						return require("codecompanion.adapters").extend("codex", {
							defaults = {
								auth_method = "chat-gpt",
							},
						})
					end,
				},
			},
			interactions = {
				chat = {
					adapter = "codex",
				},
			},
			display = {
				chat = {
					window = {
						layout = "vertical",
						width = 0.45,
					},
					input = {
						layout = "split",
						height = 8,
					},
				},
			},
		},
		keys = {
			{
				"<leader>ac",
				"<cmd>CodeCompanionChat Toggle<cr>",
				mode = { "n", "v" },
				desc = "AI Chat",
			},
			{
				"<leader>aa",
				"<cmd>CodeCompanionActions<cr>",
				mode = { "n", "v" },
				desc = "AI Actions",
			},
			{
				"<leader>as",
				"<cmd>CodeCompanionChat Add<cr>",
				mode = "v",
				desc = "Send selection to AI",
			},
		},
	},
	-- Use ONE Markdown renderer: render-markdown.nvim OR markview.nvim.
	{
		"MeanderingProgrammer/render-markdown.nvim",
		enabled = true,
		ft = { "markdown", "codecompanion", "codecompanion_chat_input" },
		opts = {
			file_types = { "markdown", "codecompanion", "codecompanion_chat_input" },
		},
	},
	{
		"OXY2DEV/markview.nvim",
		enabled = false, -- Set to true and set render-markdown.nvim to false if you prefer markview
		lazy = false,
		opts = {
			preview = {
				filetypes = { "markdown", "codecompanion", "codecompanion_chat_input" },
				ignore_buftypes = {},
			},
		},
	},
	{
		"HakonHarnes/img-clip.nvim",
		opts = {
			filetypes = {
				codecompanion = {
					prompt_for_file_name = false,
					template = "[Image]($FILE_PATH)",
					use_absolute_path = true,
				},
			},
		},
	},
}
