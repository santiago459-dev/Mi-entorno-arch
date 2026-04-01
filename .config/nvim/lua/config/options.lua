local undodir = vim.fn.stdpath("state") .. "/undo"

vim.cmd [[packadd packer.nvim]]
vim.cmd(":set number")
vim.cmd(":set relativenumber")
vim.cmd(":set shortmess+=c")
vim.cmd(":set nowrap")
vim.cmd [[
  hi Normal guibg=none
  hi NormalNC guibg=none
  hi SignColumn guibg=none
  hi EndOfBuffer guibg=none
]] -- Hacer que ciertos componentes se mantengan opacos cuando el fondo es transparente

vim.o.showmode = false -- Desactiva los msg predeterminados de nvim (--insert--, ...)
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.relativenumber = true
vim.o.completeopt = "menu,menuone,noselect"
vim.o.omnifunc = "" -- Desactivar omni
vim.o.shada = "!,'1000,<50,s20,h" -- Guarda historial de comandos, archivos...

vim.opt.signcolumn = "yes" -- Activa de manera predetermianda la columna izquierda
vim.opt.cmdheight = 0 -- Hace q la cmdline no ocupe espacio (debajo de lualine)
vim.opt.undofile = true -- Activa el "recuerdo" para nvim
vim.opt.undodir = vim.fn.stdpath("state") .. "/undo"

if vim.fn.has("clipboard") == 1 then
   vim.opt.clipboard:append({ "unnamedplus" })
end

if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end

