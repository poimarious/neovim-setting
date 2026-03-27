local M = {}

M.run = function()
    vim.cmd('silent! write')
    local bash_path = "C:/Program Files/Git/bin/bash.exe"
    local command = "cd .. && ./run.sh"

    vim.cmd("split | term \"" .. bash_path .. "\" -c \"" .. command .. "\"")
end

return M
