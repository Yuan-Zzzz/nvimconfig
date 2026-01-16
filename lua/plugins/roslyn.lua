return {
  {
    "seblj/roslyn.nvim",
    ft = "cs", -- 仅在打开 C# 文件时加载
    opts = {
      -- 这里放你的配置选项
      -- 注意：你不需要手动下载 Roslyn，插件会自动处理
    },
    init = function()
        -- 这是一个必须的步骤，用于确保文件类型检测正确
        -- 尽管 roslyn.nvim 通常会自动处理，但有时需要显式设置
    end,
    dependencies = {
        "blink.cmp", -- 如果你使用 blink.cmp
        -- 或者 "hrsh7th/cmp-nvim-lsp", -- 如果你使用 nvim-cmp
    },
    config = function()
      -- 获取 cmp 的 capabilities (用于自动补全)
      -- 如果你使用的是 blink.cmp:
      local capabilities = require('blink.cmp').get_lsp_capabilities() 
      -- 如果你使用的是 nvim-cmp，请取消下面这行的注释并使用它：
      -- local capabilities = require('cmp_nvim_lsp').default_capabilities()

      require("roslyn").setup({
        -- 传递 capabilities 以启用自动补全
        capabilities = capabilities,

        -- 可选：自定义 on_attach 函数来绑定按键
        on_attach = function(client, bufnr)
          -- 示例：绑定 'gd' 跳转定义
          -- 注意：Neovim 0.10+ 默认已经有了 'gd'，这里只是演示
          -- vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Go to Definition" })
        end,

        -- 配置项
        config = {
            settings = {
                ["csharp|inlay_hints"] = {
                    csharp_enable_inlay_hints_for_implicit_object_creation = true,
                    csharp_enable_inlay_hints_for_implicit_variable_types = true,
                    csharp_enable_inlay_hints_for_lambda_parameter_types = true,
                    csharp_enable_inlay_hints_for_types = true,
                    dotnet_enable_inlay_hints_for_indexer_parameters = true,
                    dotnet_enable_inlay_hints_for_literal_parameters = true,
                    dotnet_enable_inlay_hints_for_object_creation_parameters = true,
                    dotnet_enable_inlay_hints_for_other_parameters = true,
                    dotnet_enable_inlay_hints_for_parameters = true,
                    dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
                    dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
                },
                ["csharp|code_lens"] = {
                    dotnet_enable_references_code_lens = true,
                },
            },
        },
        -- 指定 Roslyn 的具体设置
        -- 通常保持默认即可，插件会自动下载匹配的 Microsoft.CodeAnalysis.LanguageServer
        -- exe = 'Microsoft.CodeAnalysis.LanguageServer', 
      })
    end
  }
}
