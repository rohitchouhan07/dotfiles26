return {
{
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',

  opts = {
            ensure_installed = {
                "bash",
                "c",
                "cpp",
                "rust",
                "go",
                "gomod",
                "gosum",
                "lua",
                "python",
                "javascript",
                "typescript",
                "tsx",
                "json",
                "yaml",
                "toml",
                "markdown",
                "markdown_inline",
                "vim",
                "vimdoc",
                "query",
                "regex",
                "terraform",
                "dockerfile",
            },

            highlight = {
                enable = true,
            },

            indent = {
                enable = true,
            },
        },
    },
}
