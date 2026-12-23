vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = function(modes, key, command, config)
    vim.keymap.set(modes, key, command, config)
end

map("n", "<leader>bp", "<cmd>bprevious<cr>", { desc = "Move to previous buffer" })

map("n", "<leader>fe", "<cmd>Explore<cr>", { silent = true })
map({ "n", "i", "v", "x", "t" }, "<C-c>", "<esc><esc><esc>", { silent = true })
map('n', '-', '$')
map("n", "J", "mzJ`z")

-- move Lines
map("n", "<M-j>", "<cmd>m .+1<cr>==", { desc = "Move down" })
map("n", "<M-k>", "<cmd>m .-2<cr>==", { desc = "Move up" })
map("i", "<M-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move down" })
map("i", "<M-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move up" })
map("v", "<M-j>", ":m '>+1<cr>gv=gv", { desc = "Move down" })
map("v", "<M-k>", ":m '<-2<cr>gv=gv", { desc = "Move up" })

-- better indenting
map({"v", "x"}, "<", "<gv")
map({"v", "x"}, ">", ">gv")

-- formating
map("v", "<leader><tab>f", "<CMD>'<,'>!tr -s \" \" | column -t -s \"|\" -o \"|\"<CR>", {
    desc = "Format a markdown table",
})

-- tabs
map("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
-- map("n", "<leader><tab>t", "<cmd>tabnew<cr><cmd>term<cr>", { desc = "Open Terminal in new Tab" })
map("n", "<leader><tab>t", function()
    local dir = vim.g.WorkspaceFolder or vim.fn.getcwd()
    vim.cmd("tabnew")
    vim.fn.termopen(vim.o.shell, { cwd = dir })
    vim.cmd("startinsert")
end, { desc = "Open Terminal in new Tab" })
map("t", "<ESC>", "<C-\\><C-n>")
map({ "n", "t" }, "<leader><tab>k", "<CMD>bd!<CR>", { desc = "Forcefully kill a buffer useful for terminal buffer" })
map("n", "<leader>pk", '<CMD>call chansend(b:terminal_job_id, "\\x03")<CR>', { desc = "Kill a process in a terminal mode" })

-- utilities
map("n", "<leader>er", "<cmd>edit $MYVIMRC<cr>", { desc = "Edit VIMRC" })
map("n", "<leader>pm", function()
    if not vim.g.project_build_cmd then
        vim.g.project_build_cmd = vim.fn.input("Enter build command > ")
        print("Setting build command into \"" .. vim.g.project_build_cmd .. "\"")
    end
    if vim.g.project_build_cmd == "" then
        vim.g.project_build_cmd = vim.fn.input("Enter build command > ")
        print("Setting build command into \"" .. vim.g.project_build_cmd .. "\"")
    end
    print("Running " .. vim.g.project_build_cmd)
    vim.cmd("terminal " .. vim.g.project_build_cmd)
end, { noremap = true, silent = false, desc = "Execute a command to make (build) the project"})

map("n", "<leader>rpm", function()
    vim.g.project_build_cmd = vim.fn.input("Enter build command > ")
    print("Setting build command into \"" .. vim.g.project_build_cmd .. "\"")
end, { noremap = true, silent = false, desc = "Reset the command to make (build) the project"})

