return {

	-- File management
	{
		'stevearc/oil.nvim',
		event = 'VeryLazy',
		opts = { columns = { "icon", "mtime", } },
		dependencies = { { 'echasnovski/mini.icons', opts = {} } },
	},

	-- Utility plugins
	{ 'tpope/vim-surround', event = 'VeryLazy' },
	{ 'tpope/vim-sleuth', },
	{ 'tpope/vim-repeat',   event = 'VeryLazy' },
	{ 'mbbill/undotree',    event = 'VeryLazy' },
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {},
		keys = {
			{
				"<leader>?",
				function() require("which-key").show({ global = false }) end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},

	-- Comments and todos
	{
		'folke/todo-comments.nvim',
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { 'nvim-lua/plenary.nvim' },
		config = function()
			require("todo-comments").setup({ columns = { "icon", "mtime", }, })
		end
	},

	-- Git integration
	{
		'lewis6991/gitsigns.nvim',
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			watch_gitdir = {
				interval = 0,
				follow_files = false,
			},
			signs = {
				add = { text = '+' },
				change = { text = '~' },
				delete = { text = '_' },
				topdelete = { text = '‾' },
				changedelete = { text = '~' },
			},
		},
		config = function(_, opts)
			local gitsigns = require("gitsigns")
			gitsigns.setup(opts)

			local group = vim.api.nvim_create_augroup("GitsignsRefresh", { clear = true })
			vim.api.nvim_create_autocmd("InsertLeave", { group = group, callback = gitsigns.refresh })
			vim.api.nvim_create_autocmd("BufWritePost", { group = group, callback = gitsigns.refresh })
			vim.api.nvim_create_autocmd("BufEnter", { group = group, callback = gitsigns.refresh })
			vim.api.nvim_create_autocmd("FocusGained", { group = group, callback = gitsigns.refresh })
		end,
	},
	{
		'f-person/git-blame.nvim',
		event = 'VeryLazy',
		opts = {
			enabled = false,
			message_template = ' <summary> • <date> • <author> ',
			date_format = '%m-%d-%Y',
			virtual_text_column = math.floor(vim.api.nvim_win_get_width(0) * 0.45),
		},
	},
	{
		'NeogitOrg/neogit',
		event = 'VeryLazy',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'sindrets/diffview.nvim',
		},
		config = function()
			require("diffview").setup({})
		end
	},

	{ -- Incremental rename
		"smjonas/inc-rename.nvim",
		event = 'VeryLazy',
		opts = { input_buffer_type = "snacks", }
	},

	-- AI integration
	{
		"coder/claudecode.nvim",
		dependencies = { "folke/snacks.nvim" },
		config = true,
		opts = { terminal_cmd = "DISABLE_CC_STATUSLINE=1 claude", },
		keys = {
			{ "<leader>a",  nil,                              desc = "AI/Claude Code" },
			{ "<leader>ac", "<cmd>ClaudeCode<cr>",            desc = "Toggle Claude" },
			{ "<leader>af", "<cmd>ClaudeCodeFocus<cr>",       desc = "Focus Claude" },
			{ "<leader>ar", "<cmd>ClaudeCode --resume<cr>",   desc = "Resume Claude" },
			{ "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
			{ "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
			{ "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>",       desc = "Add current buffer" },
			{ "<leader>as", "<cmd>ClaudeCodeSend<cr>",        mode = "v",                  desc = "Send to Claude" },
			{
				"<leader>as",
				"<cmd>ClaudeCodeTreeAdd<cr>",
				desc = "Add file",
				ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
			},
			-- Diff management
			{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
			{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>",   desc = "Deny diff" },
		},
	},
	{
		"Exafunction/windsurf.nvim",
		dependencies = { "nvim-lua/plenary.nvim", },
		config = function()
			require("codeium").setup({
				enable_chat = false, -- TODO: If they embed it in nvim, then maybe
				enable_cmp_source = false,
				virtual_text = {
					enabled = true,
				}
			})
		end
	},

	{
		"kndndrj/nvim-dbee",
		cmd = "Dbee",
		dependencies = { "MunifTanjim/nui.nvim", },
		build = function()
			require("dbee").install()
		end,
		config = function()
			require("dbee").setup(
				{
					default_connection = nil,
					editor = {
						mappings = {
							-- run what's currently selected on the active connection
							{ key = "BB", mode = "v", action = "run_selection" },
							-- run the whole file on the active connection
							{ key = "BB", mode = "n", action = "run_file" },
						},
					},
				}
			)
		end,
	},
}
