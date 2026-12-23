-- Developer tools - telescope, grapple, conform, lint
-- These are invoked via specific commands or keymaps

return {
	-- Telescope - fuzzy finder
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-telescope/telescope-fzy-native.nvim",
		},
		tag = "v0.2.1",
		keys = {
			{
				"<leader>ff",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Find files",
			},
			{
				"<leader>fg",
				function()
					require("telescope.builtin").live_grep()
				end,
				desc = "Live grep",
			},
			{
				"<leader>fq",
				function()
					require("telescope.builtin").quickfix()
				end,
				desc = "Quickfix",
			},
			{
				"<leader>fl",
				function()
					require("telescope.builtin").loclist()
				end,
				desc = "Location list",
			},
			{
				"<leader>fw",
				-- require("telescope.builtin").grep_string,
				function()
					require("telescope.builtin").live_grep({
						default_text = vim.fn.expand("<cword>"),
					})
				end,
				desc = "Grep current string",
				mode = "n",
			},
			{
				"<leader>fw",
				function()
					-- Yank the current visual selection into the 'z' register
					vim.cmd('noau normal! "zy"')
					local selection = vim.fn.getreg("z")
					-- Escape special characters for ripgrep
					selection = string.gsub(selection, '["-]', "\\%1")
					require("telescope.builtin").live_grep({
						default_text = selection,
					})
				end,
				desc = "Grep current selection in visual mode",
				mode = "v",
			},
		},
		config = function()
			require("config.telescope")
		end,
	},

	-- Grapple - quick file navigation
	{
		"cbochs/grapple.nvim",
		opts = {
			scope = "git",
			icons = false,
			status = false,
		},
		keys = {
			{
				"<leader>a",
				function()
					require("grapple").tag()
				end,
				desc = "Tag current file",
			},
			{
				"<leader>ha",
				function()
					require("grapple").toggle_tags()
				end,
				desc = "Grapple menu",
			},
			{
				"<leader>1",
				function()
					require("grapple").select({ index = 1 })
				end,
				desc = "Grapple file 1",
			},
			{
				"<leader>2",
				function()
					require("grapple").select({ index = 2 })
				end,
				desc = "Grapple file 2",
			},
			{
				"<leader>3",
				function()
					require("grapple").select({ index = 3 })
				end,
				desc = "Grapple file 3",
			},
			{
				"<leader>4",
				function()
					require("grapple").select({ index = 4 })
				end,
				desc = "Grapple file 4",
			},
			{
				"<leader>5",
				function()
					require("grapple").select({ index = 5 })
				end,
				desc = "Grapple file 5",
			},
			{
				"<leader>6",
				function()
					require("grapple").select({ index = 6 })
				end,
				desc = "Grapple file 6",
			},
			{
				"<leader>7",
				function()
					require("grapple").select({ index = 7 })
				end,
				desc = "Grapple file 7",
			},
			{
				"<leader>8",
				function()
					require("grapple").select({ index = 8 })
				end,
				desc = "Grapple file 8",
			},
			{
				"<leader>9",
				function()
					require("grapple").select({ index = 9 })
				end,
				desc = "Grapple file 9",
			},
		},
	},

	-- Conform - formatting
	{
		"stevearc/conform.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("config.conform")
		end,
	},

	-- Nvim-lint - linting
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("config.lint")
		end,
	},
}
