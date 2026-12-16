return {
	"isakbm/gitgraph.nvim",

	dependencies = {
		"sindrets/diffview.nvim",
	},

	keys = {
		{
			"<leader>gg",
			function()
				require("gitgraph").draw({}, {
					all = true,
					max_count = 5000,
				})
			end,
			desc = "Git Graph",
		},
	},

	opts = {
		-- ╭────────────────────────────╮
		-- │        Graph Symbols       │
		-- ╰────────────────────────────╯
		symbols = {
			-- Commit
			commit = "●",
			merge_commit = "◆",
			commit_end = "●",
			merge_commit_end = "◆",

			-- Lines
			GVER = "│",
			GHOR = "─",

			-- Rounded corners
			GCLD = "╮",
			GCRD = "╭",
			GCLU = "╯",
			GCRU = "╰",

			-- Branch connections
			GLRU = "┴",
			GLRD = "┬",
			GLUD = "┤",
			GRUD = "├",
		},

		-- ╭────────────────────────────╮
		-- │        Commit Format       │
		-- ╰────────────────────────────╯
		format = {
			timestamp = "%d/%m/%y %H:%M",
			fields = {
				"hash",
				"timestamp",
				"author",
				"branch_name",
				"tag",
			},
		},

		-- ╭────────────────────────────╮
		-- │      Diffview Integration  │
		-- ╰────────────────────────────╯
		hooks = {
			on_select_commit = function(commit)
				vim.cmd("DiffviewOpen " .. commit.hash .. "^!")
			end,

			on_select_range_commit = function(from, to)
				vim.cmd("DiffviewOpen " .. from.hash .. "~1.." .. to.hash)
			end,
		},
	},

	config = function(_, opts)
		require("gitgraph").setup(opts)

		-- ╭────────────────────────────╮
		-- │      Catppuccin Mocha      │
		-- ╰────────────────────────────╯
		local function colors()
			local hl = vim.api.nvim_set_hl

			local palette = {
				"#89b4fa", -- Blue
				"#a6e3a1", -- Green
				"#cba6f7", -- Mauve
				"#fab387", -- Peach
				"#f38ba8", -- Red
			}

			-- Branch colors
			for i, color in ipairs(palette) do
				hl(0, "GitGraphBranch" .. i, {
					fg = color,
				})
			end

			-- Commit hash
			hl(0, "GitGraphHash", {
				fg = "#f9e2af",
			})

			-- Author
			hl(0, "GitGraphAuthor", {
				fg = "#94e2d5",
			})

			-- Timestamp
			hl(0, "GitGraphTimestamp", {
				fg = "#9399b2",
			})

			-- Branch name
			hl(0, "GitGraphBranchName", {
				fg = "#cba6f7",
				bold = true,
			})

			-- Git tag
			hl(0, "GitGraphBranchTag", {
				fg = "#fab387",
			})
		end

		colors()

		-- Restore colors when changing theme
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("GitGraphColors", { clear = true }),
			callback = colors,
		})
	end,
}
