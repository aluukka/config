return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    ft = { 'markdown' },
    opts = {},
  },
  {
    '3rd/image.nvim',
    ft = { 'markdown' },
    config = function()
      require('image').setup({
        backend = 'kitty',
        integrations = {
          markdown = {
            enabled = true,
            clear_in_insert_mode = true,
            download_remote_images = false,
            only_render_image_at_cursor = true,
          },
        },
        max_width_window_percentage = 150,
        max_height_window_percentage = 150,
        scale_factor = 1.5,
      })
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
