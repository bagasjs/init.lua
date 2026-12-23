-- line number
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 6

-- indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- conviniency
vim.opt.scrolloff = 8
vim.opt.updatetime = 50

-- others
vim.opt.wrap = true
vim.opt.swapfile = false
vim.opt.clipboard = "unnamedplus"
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.backup = false -- creates a backup file
vim.opt.termguicolors = true -- True color support
vim.opt.undofile = true

-- Netrw
vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
vim.g.loaded_netrw = nil
vim.g.loaded_netrwPlugin = nil


local is_windows = vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1
if is_windows then
    local bash_path = vim.fn.exepath("bash")

    if vim.fn.executable(bash_path) == 1 then
        vim.opt.shell = '"' .. bash_path .. '"'
        vim.opt.shellcmdflag = "-c"
        vim.opt.shellquote = ""
        vim.opt.shellxquote = ""
        vim.opt.shellslash = true
    end
end
