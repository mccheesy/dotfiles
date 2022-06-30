local M = {}

M.config = function()
	local tree_cb = require("nvim-tree.config").nvim_tree_callback
	require("nvim-tree").setup({
		disable_netrw = true,
		open_on_setup = true,
		sync_root_with_cwd = true,
		update_focused_file = {
			enable = true,
		},
		diagnostics = {
			enable = true,
			show_on_dirs = true,
		},
		view = {
			width = 40,
			side = vim.g.code_explorer_side or "right",
			mappings = {
				custom_only = false,
				list = {
					{ key = { "<CR>", "o", "<2-LeftMouse>" }, cb = tree_cb("edit") },
					{ key = { "<2-RightMouse>", "C" }, cb = tree_cb("cd") },
					{ key = { "<C-v>", "v" }, cb = tree_cb("vsplit") },
					{ key = "<C-s>", cb = tree_cb("split") },
					{ key = "<C-t>", cb = tree_cb("tabnew") },
					{ key = "<", cb = tree_cb("prev_sibling") },
					{ key = ">", cb = tree_cb("next_sibling") },
					{ key = "P", cb = tree_cb("parent_node") },
					{ key = "<BS>", cb = tree_cb("close_node") },
					{ key = "<S-CR>", cb = tree_cb("close_node") },
					{ key = "<Tab>", cb = tree_cb("preview") },
					{ key = "K", cb = tree_cb("first_sibling") },
					{ key = "J", cb = tree_cb("last_sibling") },
					{ key = "I", cb = tree_cb("toggle_ignored") },
					{ key = "H", cb = tree_cb("toggle_dotfiles") },
					{ key = "R", cb = tree_cb("refresh") },
					{ key = "a", cb = tree_cb("create") },
					{ key = "d", cb = tree_cb("remove") },
					{ key = "r", cb = tree_cb("rename") },
					{ key = "<C-r>", cb = tree_cb("full_rename") },
					{ key = "x", cb = tree_cb("cut") },
					{ key = "c", cb = tree_cb("copy") },
					{ key = "p", cb = tree_cb("paste") },
					{ key = "y", cb = tree_cb("copy_name") },
					{ key = "Y", cb = tree_cb("copy_path") },
					{ key = "gy", cb = tree_cb("copy_absolute_path") },
					{ key = "[g", cb = tree_cb("prev_git_item") },
					{ key = "]g", cb = tree_cb("next_git_item") },
					{ key = "-", cb = tree_cb("dir_up") },
					{ key = "q", cb = tree_cb("close") },
					{ key = "g?", cb = tree_cb("toggle_help") },
				},
			},
		},
		renderer = {
			add_trailing = true,
			group_empty = true,
			highlight_opened_files = "icon",
			indent_markers = {
				enable = true,
			},
		},
		filters = {
			custom = { ".cache", ".git", "node_modules", "vendor" },
		},
		actions = {
			open_file = {
				resize_window = false,
			},
		},
	})
end

return M
