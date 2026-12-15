return {
  -- Roomier bufferline tabs with clear active tab visibility over transparent backgrounds
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        separator_style = "thick",
        tab_size = 22,
        max_name_length = 24,
        indicator = {
          style = "underline",
        },
        show_buffer_close_icons = true,
        show_close_icon = true,
        diagnostics = "nvim_lsp",
      },
      highlights = {
        buffer_selected = {
          bold = true,
          italic = false,
        },
      },
    },
  },
}
