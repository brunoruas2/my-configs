-- Language highlight

return {
  'nvim-treesitter/nvim-treesitter',
  build = ":TSUpdate",
  tag = "v0.10.0",
  lazy = false,
  config = function()
    local configs = require("nvim-treesitter.configs")
    configs.setup({
      highlight = { enable = true },
      indent = { enable = true },
      autoage = { enable = true },
      ensure_installed = {
        "c_sharp", "go", "lua", "ruby", "tsx", "typescript", "vim", "html", "javascript", "query", "vimdoc" -- add whatever coding language that you use in your day-to-day
      },
      auto_install = false,
    })
  end
}
