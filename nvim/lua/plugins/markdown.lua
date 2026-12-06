return {
  -- Full render-markdown.nvim configuration with Obsidian-like live preview
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      preset = "obsidian",
      heading = {
        enabled = true,
        sign = true,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        position = "overlay",
        width = "full",
      },
      code = {
        enabled = true,
        sign = true,
        style = "full",
        position = "left",
        width = "block",
        right_pad = 2,
      },
      checkbox = {
        enabled = true,
      },
      bullet = {
        enabled = true,
        icons = { "●", "○", "◆", "◇" },
      },
      pipe_table = {
        enabled = true,
        preset = "round",
        style = "full",
      },
    },
    ft = { "markdown", "norg", "rmd", "org", "codecompanion" },
  },

  -- Silence noisy markdownlint warnings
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
