return {
  'akinsho/bufferline.nvim',
  version = "*",
  dependencies = { 'nvim-tree/nvim-web-devicons' }, -- Для иконок файлов
  config = function()
    require('bufferline').setup({
      options = {
        -- Режим "buffers" показывает только буферы (а не табы Neovim)
        mode = 'buffers',
	-- Show numbers
	numbers = 'ordinal',
        -- Показывать иконку закрытия в правом углу строки
        show_close_icon = true,
        -- Автоматически скрывать панель, если открыт только 1 буфер
        always_show_bufferline = false,
        -- Разделители между вкладками
        separator_style = 'slant',
      },
    })
  end
}
