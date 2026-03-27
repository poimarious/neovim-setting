--|---------------------------------------------------------|
--|   ||==========      ===========       =============     |
--|   ||          ||  ||           ||         ||||          |
--|   ||          ||  ||           ||         ||||          |
--|   ||          ||  ||           ||         ||||          |
--|   ||          ||  ||           ||         ||||          |
--|   ||==========    ||           ||         ||||          |
--|   ||              ||           ||         ||||          |
--|   ||              ||           ||         ||||          |
--|   ||              ||           ||         ||||          |
--|   ||              ||           ||         ||||          |
--|   ||                ===========       =============     |
--|---------------------------------------------------------|
-- poimarious@gmail.com
-- https://github.com/poimarious

local config_path = vim.fn.stdpath("config")
local lazypath = config_path .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins") -- link plugins folder to init
require("plugins.keymaps") -- keymaps settings
require("compiler.BuildSystem") -- Build System

local opt = vim.opt

opt.number = true
opt.splitright = true
opt.splitbelow = true 
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.termguicolors = true
opt.cursorline = true
vim.o.guifont = "Jetbrains Mono:h18"
vim.opt.clipboard = 'unnamed'
