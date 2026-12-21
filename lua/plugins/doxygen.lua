return {
  {
    "babaybus/DoxygenToolkit.vim",
    branch = "master",
    init = function()
      vim.g.DoxygenToolkit_commentType = "C"
      vim.g.DoxygenToolkit_briefTag_funcName = "yes"
      vim.g.DoxygenToolkit_authorName = "Albert"
      vim.g.doxygen_enhanced_color = 1
    end,
    config = function()
      if vim.fn.exists(":DoxLic") ~= 2 then
        vim.notify("DoxLic unavailable. Run :Lazy update DoxygenToolkit.vim", vim.log.levels.WARN)
        return
      end

      -- The license includes its own // markers. Keep /** ... */ for :Dox.
      vim.g.DoxygenToolkit_startCommentBlock = ""
      vim.g.DoxygenToolkit_interCommentBlock = ""
      vim.g.DoxygenToolkit_endCommentBlock = ""
      vim.g.DoxygenToolkit_licenseTag = table.concat({
        "// THIS FILE IS PART OF XLEAN.AI xLeanOS PROJECT",
        "//",
        "// It is prohibited to use it for other business",
        "// activities before it is allowed.",
        "//",
        "// Copyright (c) 2026 xLean Robotics Co., Ltd.",
      }, "\r")

      vim.api.nvim_create_autocmd("BufNewFile", {
        group = vim.api.nvim_create_augroup("DoxLicenseOnNewFile", { clear = true }),
        pattern = { "*.cpp", "*.cc", "*.c", "*.h", "*.hpp" },
        command = "DoxLic",
      })
    end,
  },
}
