return {
  {
    'romgrk/barbar.nvim',
    dependencies = {
      'lewis6991/gitsigns.nvim',     -- 可选：显示 git 状态
      'nvim-tree/nvim-web-devicons', -- 必须：图标支持
    },
    init = function() vim.g.barbar_auto_setup = false end,
    opts = {
      -- 动画效果
      animation = true,
      -- 自动隐藏（当只有一个 buffer 时）
      auto_hide = false,
      -- 标签栏图标配置
      icons = {
        buffer_index = false,
        buffer_number = false,
        button = '×', -- 关闭按钮
        -- 配置 git 状态图标
        gitsigns = {
          added = { enabled = true, icon = '+' },
          changed = { enabled = true, icon = '~' },
          deleted = { enabled = true, icon = '-' },
        },
        filetype = { enabled = true },
      },
      -- 侧边栏偏移（适配 NvimTree）
      sidebar_filetypes = {
        NvimTree = true,
      },
    },
  }
}
