return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- This is where you set the specific style
      vim.cmd([[colorscheme tokyonight-night]])
    end,
  },
  -- You can keep rose-pine here or remove it
  { "rose-pine/neovim", name = "rose-pine" },
}
