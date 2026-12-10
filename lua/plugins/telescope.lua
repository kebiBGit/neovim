-- build = "make" for telescope-fzf-native.nvim
vim.api.nvim_create_autocmd("PackChanged", {
	pattern = "telescope-fzf-native.nvim",
	desc = "Run make after pack changed",
	group = vim.api.nvim_create_augroup("fzf_native_build", { clear = true }),
	callback = function(e)
		local kind = e.data.kind
		if kind == "install" or kind == "update" then
			vim.system({ "make" }, { cwd = e.data.path }):wait()
		end
	end,
})

vim.pack.add({
	"https://github.com/nvim-telescope/telescope-ui-select.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
})

local telescope = require("telescope")
local builtin = require("telescope.builtin")
local actions = require("telescope.actions")
local themes = require("telescope.themes")

-- keep track of hidden toggle
local show_hidden = false

local function find_files_toggle_hidden()
	show_hidden = not show_hidden
	builtin.find_files({ hidden = show_hidden })
end

telescope.setup({
	defaults = {
		file_ignore_patterns = {
			"^venv/",
			"**/venv/*",
			"^.venv/",
			"__pycache__/",
			"%.pyc$",
			"^node_modules/",
			"**/node_modules/*",
			"^.node_modules/",
		},
		mappings = {
			i = {
				["<C-h>"] = function(prompt_bufnr)
					actions.close(prompt_bufnr)
					find_files_toggle_hidden()
				end,
			},
			n = {
				["<C-h>"] = function(prompt_bufnr)
					actions.close(prompt_bufnr)
					find_files_toggle_hidden()
				end,
			},
		},
	},
	extensions = {
		["ui-select"] = {
			themes.get_dropdown({}),
		},
		["fzf"] = {
			fuzzy = true, -- false will only do exact matching
			override_generic_sorter = true, -- override the generic sorter
			override_file_sorter = true, -- override the file sorter
			case_mode = "smart_case", -- or "ignore_case" or "respect_case"
		},
	},
})

-- Keymaps
-- vim.keymap.set("n", "<C-f>", builtin.find_files, {}) -- unused
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
vim.keymap.set("n", "<leader>fo", builtin.oldfiles, {})
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set("n", "<leader>fb", function()
	builtin.buffers()
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", true)
end, { desc = "Telescope buffers" })

telescope.load_extension("ui-select")
telescope.load_extension("fzf")
