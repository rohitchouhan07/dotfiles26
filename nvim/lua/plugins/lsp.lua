return {
    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "lua_ls",
                "gopls",
                "pyright",
                "bashls",
                "jsonls",
                "yamlls",
                "terraformls",
                "rust_analyzer",
            },
        },
    },

    {
        "neovim/nvim-lspconfig",
         config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()

            vim.lsp.config("*", {
              capabilities = capabilities,
            })
            vim.lsp.enable({
                "lua_ls",
                "gopls",
                "pyright",
                "bashls",
                "jsonls",
                "yamlls",
                "terraformls",
                "rust_analyzer",
            })
        end,
    },
}
