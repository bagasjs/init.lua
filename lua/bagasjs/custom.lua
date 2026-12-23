-- Default workspace fallback (optional)
local function set_workspace_unsafe(dirPath)
    local full_path = vim.fn.fnamemodify(dirPath, ":p")
    if vim.fn.isdirectory(full_path) == 1 then
        vim.g.Workspace = full_path
        vim.fn.chdir(vim.g.Workspace)
        print("Workspace set to: " .. full_path)
    else
        vim.notify("Directory does not exist: " .. full_path, vim.log.levels.ERROR)
    end
end

vim.g.Workspace = vim.fn.expand("~")
set_workspace_unsafe(vim.g.Workspace)

vim.api.nvim_create_user_command("Workspace", function()
    print(vim.g.Workspace)
end, { desc = "Show current workspace" })

vim.api.nvim_create_user_command("WorkspaceSet",
    function(opts)
        set_workspace_unsafe(opts.args)
    end,
    {
        nargs = 1,
        desc  = "Set workspace",
        complete = "dir"
    }
)

vim.api.nvim_create_user_command("WorkspaceHere", function()
    local bufname = vim.api.nvim_buf_get_name(0)
    if vim.startswith(bufname, "oil://") then
        bufname = bufname:gsub("^oil://", ""):gsub("^/([a-zA-Z])/", "%1:/"):gsub("/", "\\")
    end
    bufname = vim.fn.fnamemodify(bufname, ":p")
    if vim.fn.isdirectory(bufname) ~= 1 then
        bufname = vim.fn.fnamemodify(bufname, ":h")
    end
    print(bufname)
    vim.cmd.WorkspaceSet(bufname)
end, { desc = "Set workspace folder to current folder (if in explorer mode) or folder of opened file" })
