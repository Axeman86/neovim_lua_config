local markdownlint_args = { "--config", vim.fs.joinpath(vim.fn.stdpath("config"), ".markdownlint-cli2.yaml") }

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nushell = { enabled = vim.fn.executable("nu") == 1 },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = { prepend_args = markdownlint_args },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        ["markdownlint-cli2"] = { prepend_args = markdownlint_args },
      },
    },
  },
}
