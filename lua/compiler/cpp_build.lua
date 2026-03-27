local M = {}

M.run = function()
    local file_name = vim.fn.expand('%:r') 
    local command = string.format("g++ %s.cpp -o %s.exe && %s.exe", file_name, file_name, file_name)
    vim.cmd('split | term ' .. command)
    vim.cmd('startinsert')
end

return M
