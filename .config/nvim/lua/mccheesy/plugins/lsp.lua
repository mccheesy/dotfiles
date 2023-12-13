return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "j-hui/fidget.nvim"
  },
  config = function()
    -- see: https://github.com/neovim/nvim-lspconfig/issues/804
    local util = require("lspconfig.util")
    require("lspconfig").gopls.setup({
      root_dir = function(fname)
         local mod_cache = vim.trim(vim.fn.system 'go env GOMODCACHE')
         if fname:sub(1, #mod_cache) == mod_cache then
            local clients = vim.lsp.get_active_clients { name = 'gopls' }
            if #clients > 0 then
               return clients[#clients].config.root_dir
            end
         end
         return util.root_pattern 'go.work'(fname) or util.root_pattern('go.mod', '.git')(fname)
      end,
   })
    require("mason").setup({
      ui = {
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗"
        }
      }
    })
    require("mason-lspconfig").setup()
  end,
}
