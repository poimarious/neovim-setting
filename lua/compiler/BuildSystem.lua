local function build_and_run()
    local file_extension = vim.fn.expand('%:e')
    local file_name = vim.fn.expand('%:r')
    local bash_path = "C:/Program Files/Git/bin/bash.exe"
    vim.cmd('silent! write')
    if file_extension == 'cpp' then 
        local cpp = require("compiler.cpp_build")
        cpp.run()
    elseif file_extension == 'java' then 
        local java = require("compiler.java_build")
        java.run()
    else 
        print("Error!")
    end
end

vim.keymap.set('n', '<C-B>', build_and_run, { desc = "Build and Run" })

