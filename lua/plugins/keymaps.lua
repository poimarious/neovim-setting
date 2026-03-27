local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

map('n', '<C-Tab>', '<Cmd>BufferNext<CR>', opts)
return {}
