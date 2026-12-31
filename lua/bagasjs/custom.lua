local function chdir_here()
    local bufname = vim.api.nvim_buf_get_name(0)
    if vim.startswith(bufname, "oil://") then
        bufname = bufname:gsub("^oil://", ""):gsub("^/([a-zA-Z])/", "%1:/"):gsub("/", "\\")
    end
    bufname = vim.fn.fnamemodify(bufname, ":p")
    -- preprocess if file
    if vim.fn.isdirectory(bufname) ~= 1 then
        bufname = vim.fn.fnamemodify(bufname, ":h")
    end
    -- go to bufname if it's actually directory
    if vim.fn.isdirectory(bufname) == 1 then
        print("Current working directory is changed to " .. bufname)
        vim.fn.chdir(bufname)
    else
        vim.notify("Directory does not exist: " .. bufname, vim.log.levels.ERROR)
    end
end

vim.api.nvim_create_user_command("CwdHere", 
    function(opts)
        -- Strictly only run the command if it's properly typed
        if vim.fn.histget(":", -1) == "CwdHere" then
            chdir_here()
        end
    end,
    { 
        nargs = 0,
        desc = "Change directory to current folder (if in explorer mode) or buffer's file location" 
    }
)

