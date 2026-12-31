local lsp_config = {
    clangd = {
        cmd  = { "clangd" },
    }
    -- pyright = {
    --     cmd = { "pyright" },
    -- }
}

for name, config in pairs(lsp_config) do
    vim.lsp.config(name, config)
    vim.lsp.enable(name)
end
