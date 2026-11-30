return {
  -- Configuración limpia y elegante de Markdown
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      heading = {
        sign = false,
        backgrounds = {},
        -- Oculta los '#' por completo: el título queda como texto limpio
        icons = { "" },
        position = "overlay",
        width = "block",
      },
      code = {
        sign = false,
        style = "normal",
        width = "block",
        right_pad = 0,
      },
      dash = {
        enabled = true,
        icon = "─",
      },
      bullet = {
        icons = { "•", "◦", "▪", "▫" },
      },
      checkbox = {
        enabled = true,
      },
      pipe_table = {
        style = "normal",
      },
    },
    ft = { "markdown" },
  },

  -- Silenciar warnings de markdownlint
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = {},
      },
    },
  },
}
