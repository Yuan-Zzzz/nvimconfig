-- 获取当前文件的根目录 (寻找 package.json 或 .git)
local root_files = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' }
local paths = vim.fs.find(root_files, { upward = true, stop = vim.loop.os_homedir() })
local root_dir = vim.fs.dirname(paths[1])

return {
  -- 启动命令，必须带 --stdio
  cmd = { "vtsls", "--stdio" },
  
  -- 文件类型使用 Neovim 标准全称
  filetypes = { "typescript", "javascript", "typescriptreact", "javascriptreact" },
  
  -- 使用刚才计算出的根目录
  root_dir = root_dir,
  
  -- 这里的配置是传给 vim.lsp.start 的
  settings = {
    vtsls = {
      autoUseWorkspaceTsdk = true,
    }
  }
}
