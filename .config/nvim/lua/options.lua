local opt = vim.opt
local o = vim.o
local g = vim.g

o.laststatus = 3
o.showmode = false
o.cmdheight = 0

o.clipboard = "unnamed"
o.cursorline = true
o.cursorlineopt = "number"

-- Numbers
o.rnu = true
o.numberwidth = 2
o.ruler = false

-- Indenting
o.expandtab = true
o.shiftwidth = 4
o.smartindent = true
o.tabstop = 4
o.softtabstop = 4

opt.fillchars = { eob = " " }
o.ignorecase = true
o.smartcase = true
o.mouse = "a"

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 400
o.undofile = true

g.mapleader = " "
g.maplocalleader = ","

