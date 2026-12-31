local config = {
    "nvim-treesitter/nvim-treesitter",
    config = function ()
        require("nvim-treesitter").setup({
            ensure_installed = { "javascript", "typescript", "c", "lua", "go", "rust", "php", "cpp" },
            sync_install = false,
            auto_install = true,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
            },
        })
    end
}

-- CONSIDER IF MAYBE I DON'T NEED TREESITTER
local enabled = false
if enabled then
    return config
else
    return {}
end
