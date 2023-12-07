return {
  "nvim-telescope/telescope.nvim", tag = "0.1.5",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    require("telescope").load_extension("fzf")

    local map = vim.keymap.set
    
    map("n", "<leader>/",  "<cmd>Telescope live_grep<CR>")
    map("n", "<leader>ff", "<cmd>Telescope find_files<CR>")
    map("n", "<leader>fR", "<cmd>Telescope registers<CR>")
    map("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>")
    map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
    map("n", "<leader>fb", "<cmd>Telescope buffers<CR>")
    map("n", "<leader>fc", "<cmd>Telescope commands<CR>")
    map("n", "<leader>fC", "<cmd>Telescope command_history<CR>")
    map("n", "<leader>fs", "<cmd>Telescope search_history<CR>")
  end,
}
