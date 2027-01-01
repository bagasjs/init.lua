local configs = {
    {
        name = "clangd",
        cmd  = { "clangd" },
        filetypes = { "c", "cpp" },
    },
}

for i, config in ipairs(configs) do
    vim.lsp.config[config.name] = config
    vim.lsp.enable(config.name)
end
