return {
  "junegunn/goyo.vim",
  config = function()
    local map = vim.keymap.set
    map("n", "<leader>!", "<cmd>Goyo<CR>")
  end
}
