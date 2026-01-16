-- define common options
local opts = {
    noremap = true,      -- non-recursive
    silent = true,       -- do not show message
}
-----------------
-- Insert mode --
-----------------

vim.keymap.set('i', 'jk', '<Esc>', opts)
-----------------
-- Normal mode --
-----------------

-- Hint: see `:h vim.map.set()`
-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- Resize with arrows
-- delta: 2 lines
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)

-----------------
-- Visual mode --
-----------------

-- Hint: start visual mode with the same area as the previous area and the same mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-- Barbar的按键配置
vim.keymap.set('n', '<A-,>', '<Cmd>BufferPrevious<CR>', opts)
vim.keymap.set('n', '<A-.>', '<Cmd>BufferNext<CR>', opts)

-- Neotree的按键配置
vim.keymap.set('n', '<leader>nf', ':Neotree reveal<CR>', { desc = "Neo-tree reveal file" })
-- Telecope快捷跳转
-- 使用 Telescope 进行跳转
vim.keymap.set('n', 'gd', require('telescope.builtin').lsp_definitions, { desc = "Telescope: 跳转到定义" })
vim.keymap.set('n', 'gi', require('telescope.builtin').lsp_implementations, { desc = "Telescope: 跳转到实现" })
vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, { desc = "Telescope: 查找引用" })
