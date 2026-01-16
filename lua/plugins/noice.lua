 return{
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      {
        "rcarriga/nvim-notify",
        opts = {
          background_colour = "#1d2021", -- 修复背景色警告报错
          timeout = 3000,
        }
      },
    },
    opts = {
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
      },
      presets = {
        bottom_search = false,         -- 搜索栏不放在底部
        command_palette = true,        -- 开启命令面板风格
        long_message_to_split = true, 
        lsp_doc_border = true,
      },
      -- 核心配置：自定义视图位置
      views = {
        cmdline_popup = {
          position = {
            row = "50%",               -- 强制居中（行）
            col = "50%",               -- 强制居中（列）
          },
          size = {
            width = 60,
            height = "auto",
          },
        },
        popupmenu = {
          relative = "editor",
          position = {
            row = "58%",               -- 补全菜单紧跟在居中命令行下方
            col = "50%",
          },
          size = {
            width = 60,
            height = 10,
          },
          border = {
            style = "rounded",
            padding = { 0, 1 },
          },
        },
      },
    },
  }
