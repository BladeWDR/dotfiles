-- Writing profile for Neovim.
-- Use with: NVIM_APPNAME=nvim-write nvim
-- Keep the leader key setup before lazy.nvim and any plugin configuration.
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.termguicolors = true
vim.g.have_nerd_font = true

require("lazy-bootstrap")
require("config")
