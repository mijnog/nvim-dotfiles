return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Install parsers
      require("nvim-treesitter").install({
        "c", "lua", "vim", "vimdoc",
        "python", "bash", "json", "markdown",
      }):wait(300000)

      -- Enable highlighting per filetype
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })

      -- Enable folds
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          vim.wo[0][0].foldmethod = "expr"
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.opt.foldlevel = 99 -- open all folds by default
        end,
      })
    end,
  },
}
