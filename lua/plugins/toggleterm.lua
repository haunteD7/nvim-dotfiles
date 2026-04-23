return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      open_mapping = [[<M-h>]],
      direction = "float",      
    })
  end,
}
