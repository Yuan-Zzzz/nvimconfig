return {
  "nvim-treesitter/nvim-treesitter",
  -- 强制指定使用 master 分支，这是目前最稳定的版本
  branch = "master", 
  build = ":TSUpdate",
  config = function()
    local configs = require("nvim-treesitter.configs")

    configs.setup({
      -- 1. 确保安装这些基础解析器
      -- 注意：是 "python" 而不是 "py"
      ensure_installed = { 
        "c", "cpp", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
        "python", "javascript", "typescript", "json", "yaml" 
      },
      
      -- 2. 启用高亮（这是你之前没有高亮的核心原因）
      highlight = {
        enable = true, 
        additional_vim_regex_highlighting = false,
      },
      
      -- 3. 启用缩进
      indent = {
        enable = true
      },
    })
  end,
}
