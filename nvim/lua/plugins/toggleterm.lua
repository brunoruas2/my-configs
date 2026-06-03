return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<c-\>]],
      direction = "float",
      shell = "pwsh",
      float_opts = {
        border = "curved",
        width = math.floor(vim.o.columns * 0.85),
        height = math.floor(vim.o.lines * 0.80),
        winblend = 3,
      },
      highlights = {
        FloatBorder = { link = "FloatBorder" },
      },
    })

    -- Esc sai do modo terminal sem fechar
    vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Sair do modo terminal" })

    -- Terminal dedicado ao Claude: abre no diretório do arquivo atual
    local Terminal = require("toggleterm.terminal").Terminal
    local claude_term = nil

    vim.keymap.set("n", "<leader>cc", function()
      local dir = vim.fn.expand("%:p:h")
      if claude_term == nil or not claude_term:is_open() then
        claude_term = Terminal:new({
          cmd = "claude --resume",
          dir = dir,
          direction = "float",
          float_opts = {
            border = "curved",
            width = math.floor(vim.o.columns * 0.85),
            height = math.floor(vim.o.lines * 0.80),
            winblend = 3,
          },
          on_open = function()
            vim.cmd("startinsert!")
          end,
          close_on_exit = true,
        })
        claude_term:open()
      else
        claude_term:close()
        claude_term = nil
      end
    end, { desc = "Abrir Claude no diretório do arquivo" })
  end,
}
