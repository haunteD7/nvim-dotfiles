vim.g.mapleader = " "

-- Neotree
vim.keymap.set('n', '<C-n>', '<cmd>Neotree toggle reveal<CR>', { desc = 'Toggle file tree with current file' })

-- Buffer switching
vim.keymap.set('n', '<leader>bn', '<cmd>BufferLineCycleNext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>bp', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Prev buffer' })

-- Buffer moving
vim.keymap.set('n', '<leader>bmn', '<cmd>BufferLineMoveNext<CR>', { desc = 'Move tab right' })
vim.keymap.set('n', '<leader>bmp', '<cmd>BufferLineMovePrev<CR>', { desc = 'Move tab left' })

-- Buffer closing
vim.keymap.set('n', '<leader>bc', '<cmd>bdelete<CR>', { desc = 'Close current buffer' })
vim.keymap.set('n', '<leader>bo', '<cmd>BufferLineCloseOthers<CR>', { desc = 'Close all beside current' })
vim.keymap.set('n', '<leader>bcl', '<cmd>BufferLineCloseLeft<CR>', { desc = 'Close buffers on the left' })
vim.keymap.set('n', '<leader>bcr', '<cmd>BufferLineCloseRight<CR>', { desc = 'Close buffers on the right' })

-- Quick buffer pick
vim.keymap.set('n', '<leader>bpk', '<cmd>BufferLinePick<CR>', { desc = 'Pick buffer by first letter' })

-- Browser-like buffer switching (ALT + <number>)
for i = 1, 9 do
  vim.keymap.set('n', '<A-' .. i .. '>', '<cmd>BufferLineGoToBuffer ' .. i .. '<CR>', { desc = 'Goto buffer ' .. i })
end

-- LSP 
local map = vim.keymap.set
local opts = { buffer = bufnr, noremap = true, silent = true }

-- Go to definition
map('n', 'gd', vim.lsp.buf.definition, opts)
-- Go to declaration
map('n', 'gD', vim.lsp.buf.declaration, opts)
-- Go to implementation (useful for virtual functions)
map('n', 'gi', vim.lsp.buf.implementation, opts)
-- Go to type definition
map('n', 'gy', vim.lsp.buf.type_definition, opts)
-- Find all references
map('n', 'gr', vim.lsp.buf.references, opts)
-- Show symbol info under cursor (hover)
map('n', 'K', vim.lsp.buf.hover, opts)
-- Show signature help while typing function arguments
map('i', '<C-s>', vim.lsp.buf.signature_help, opts)
-- Show available code actions (quick fixes, imports, etc.)
map('n', '<leader>ca', vim.lsp.buf.code_action, opts)
-- Rename symbol across the whole project
map('n', '<leader>rn', vim.lsp.buf.rename, opts)
-- Format current buffer
map('n', '<leader>f', function()
  vim.lsp.buf.format { async = true }
end, opts)

-- Navigate diagnostics
map('n', ']d', vim.diagnostic.goto_next, opts)
map('n', '[d', vim.diagnostic.goto_prev, opts)

-- Show diagnostics in a floating window
map('n', '<leader>e', vim.diagnostic.open_float, opts)
