return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {},
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
    wk.add({
      { "<S-h>", desc = "Aba anterior" },
      { "<S-l>", desc = "Próxima aba" },
      { "<leader>b", group = "buffers" },
      { "<leader>a", desc = "Harpoon: adicionar arquivo" },
      { "<leader>d", desc = "Harpoon: remover arquivo" },
    })
  end,
}
