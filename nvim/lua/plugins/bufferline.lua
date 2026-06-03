return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Próxima aba" },
    { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Aba anterior" },
    { "<leader>bd", "<cmd>bdelete<cr>",         desc = "Fechar aba" },
  },
  opts = {
    options = {
      offsets = {
        { filetype = "neo-tree", text = "Arquivos", highlight = "Directory", text_align = "left" },
      },
    },
  },
}
