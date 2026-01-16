return {
  'nvimdev/dashboard-nvim',
  event = 'VimEnter',
  dependencies = { 
    'nvim-tree/nvim-web-devicons', -- 必须依赖，用于显示图标
  },
  config = function()
    -- 引入 dashboard
    local dashboard = require('dashboard')

    -- 自定义 Header (Neovim Logo)
    -- 你可以去这就找更多 ASCII Art: https://www.asciiart.eu/
local logo = {
  "                             ",
  " __     __                   ",
  " \\ \\   / /                   ",
  "  \\ \\_/ /    _  __ _ _ __   ",
  "   \\   /| | | |/ _` | |_ \\   ",
  "    | | | |_| | (_| | | | |  ",
  "    |_|  \\__ _|\\__ _|_| |_|  ",
  "                               ",
  "                               ",
}

    dashboard.setup({
      theme = 'hyper', -- 使用 doom 主题
      config = {
        -- 头部 Logo
        header = logo, 
            }              
    })
  end,
}
