return {
	{
		"github/copilot.vim",

		config = function()
			vim.g.copilot_no_maps = true

			vim.g.copilot_filetypes = {
				["*"] = false,
			}
		end,
	},

	{
		"CopilotC-Nvim/CopilotChat.nvim",

		dependencies = {
			"github/copilot.vim",
			"nvim-lua/plenary.nvim",
		},

		keys = {
			{
				"<leader>cc",
				function()
					require("CopilotChat").toggle()
				end,
				mode = { "n", "v" },
				desc = "CopilotChat - Toggle window",
			},
		},

		config = function()
			require("CopilotChat").setup({
				debug = false,
				show_help = true,
				trusted_tools = true,

				window = {
					layout = "vertical",
					width = 0.4,
					height = 1,
					relative = "editor",
					row = 1,
					col = vim.o.columns,
					border = "rounded",
					title = "AI Chat",
				},

				headers = {
					user = "Rohit",
					assistant = "🤖 Claude",
					tool = "🔧 Tool",
				},
			})
		end,
	},
}
