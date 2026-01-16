return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000, -- 确保主题最先加载
    config = function()
      require("gruvbox").setup({
        terminal_colors = true, -- 开启终端颜色
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          emphasis = true,
          comments = true,
          operators = false,
          folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = false,
        invert_intend_guides = false,
        inverse = true, -- 为搜索、高亮、状态栏和错误开启反色
        contrast = "hard", -- 核心设置：可选 "soft", "medium", "hard" (hard 最黑)
        palette_overrides = {},
        overrides = {},
        dim_inactive = false,
        -- 如果你之前开启了透明背景，这里也要设为 true
        transparent_mode = true, 
      })
      -- 应用主题
      vim.cmd("colorscheme gruvbox")
    end,
  }
}
