return {
  "folke/tokyonight.nvim",
  lazy = false,    -- load at startup, since it's your main colorscheme
  priority = 1000, -- load before all other plugins
  opts = {
    style = "night",       -- "night", "storm", "moon" or "day"
    transparent = false,   -- set true to use your terminal background
    terminal_colors = true,
    styles = {
      comments = { italic = true },
      keywords = { italic = true },
      sidebars = "dark",
      floats = "dark",
    },
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
