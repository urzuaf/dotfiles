-- Read active colorscheme name from local theme-switch state (outside git)
local function read_active_colorscheme()
  local path = vim.fn.expand("~/.config/current-theme/nvim.txt")
  local f = io.open(path, "r")
  if f then
    local name = f:read("*l")
    f:close()
    if name and name ~= "" then
      return vim.trim(name)
    end
  end
  return "vscode"
end

-- Live hot-reload colorscheme when theme-switch sends SIGUSR1 to Neovim
vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    local scheme = read_active_colorscheme()
    pcall(vim.cmd.colorscheme, scheme)
  end,
})

return {
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "dark",
      transparent = true,
      italic_comments = true,
      disable_nvimtree_bg = true,
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
    },
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = true,
      theme = "dragon",
    },
  },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    opts = {
      options = {
        transparent = true,
      },
      groups = {
        all = {
          ["@markup.strong"] = { fg = "#ffa657", style = "bold" },
          ["@markup.italic"] = { fg = "#d2a8ff", style = "italic" },
          ["@markup.strikethrough"] = { fg = "#8b949e", style = "strikethrough" },
          ["@markup.raw"] = { fg = "#79c0ff", bg = "#161b22" },
          ["@markup.raw.markdown_inline"] = { fg = "#79c0ff", bg = "#161b22" },
          ["@markup.link"] = { fg = "#58a6ff", style = "underline" },
        },
      },
    },
    config = function(_, opts)
      require("github-theme").setup(opts)
    end,
  },
  {
    "Mofiqul/dracula.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent_bg = true,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = function(_, opts)
      opts.colorscheme = read_active_colorscheme()
    end,
  },
}
