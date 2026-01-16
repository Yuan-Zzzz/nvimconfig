return {
  {
    "kdheepak/lazygit.nvim",
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    -- 可选：依赖 telescope.nvim 以便在选择器里看 git 状态
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    -- 设置快捷键
    keys = {
        { "<leader>gg", "<cmd>LazyGit<cr>", desc = "打开 LazyGit" },
    },
    config = function()
        -- 这里可以放一些自定义配置
    end
  }
}
