-- Set .blade.php files to be treated as HTML
vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
    pattern = {"*.blade.php"},
    callback = function()
        vim.cmd("set filetype=html")
    end,
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
    pattern = {"*.ely"},
    callback = function()
        vim.cmd("set syntax=rust")
    end,
})

vim.api.nvim_create_autocmd({"BufNewFile", "BufRead"}, {
    pattern = {"*.asm"},
    callback = function()
        vim.cmd("set filetype=asm")
    end,
})

-- 
vim.keymap.set("n", "<leader>ll", (function()
    local command = vim.fn.input("Ex > ")
    vim.cmd("redir => r | " .. command .. " | redir END | put=r")
end), {})


