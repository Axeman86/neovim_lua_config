-- formatting configuration
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
      formatters = {
        clang_format = {
          command = vim.fn.stdpath("data") .. "/mason/bin/clang-format", -- version 15.0.6
        },
      },
    },
  },
}
