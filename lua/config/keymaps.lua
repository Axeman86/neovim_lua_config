-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set({ "n", "t" }, "<leader>ao", function()
  if vim.fn.executable("codex") ~= 1 then
    vim.notify("Codex CLI was not found in PATH", vim.log.levels.ERROR)
    return
  end

  Snacks.terminal({ "codex" }, {
    cwd = LazyVim.root(),
    count = 1,
    interactive = true,
    win = {
      style = "terminal",
      position = "right",
      width = 0.4,
      height = 0,
      enter = true,
      backdrop = false,
      wo = { winbar = " Codex " },
    },
  })
end, { desc = "Toggle Codex (right side)" })

vim.keymap.set({ "n", "t" }, "<leader>ac", function()
  if vim.fn.executable("copilot") ~= 1 then
    vim.notify("Copilot CLI was not found in PATH", vim.log.levels.ERROR)
    return
  end

  Snacks.terminal({ "copilot" }, {
    cwd = LazyVim.root(),
    count = 1,
    interactive = true,
    win = {
      style = "terminal",
      position = "right",
      width = 0.4,
      height = 0,
      enter = true,
      backdrop = false,
      wo = { winbar = " Copilot " },
    },
  })
end, { desc = "Toggle Copilot CLI (right side)" })

vim.keymap.set({ "n", "t" }, "<leader>ag", function()
  if vim.fn.executable("agy") ~= 1 then
    vim.notify("Agy CLI was not found in PATH", vim.log.levels.ERROR)
    return
  end

  Snacks.terminal({ "agy" }, {
    cwd = LazyVim.root(),
    count = 1,
    interactive = true,
    win = {
      style = "terminal",
      position = "right",
      width = 0.4,
      height = 0,
      enter = true,
      backdrop = false,
      wo = { winbar = " Agy " },
    },
  })
end, { desc = "Toggle Agy CLI (right side)" })

vim.keymap.set("n", "s", "s", { noremap = true })
vim.keymap.set("n", "S", "S", { noremap = true })
vim.keymap.set("v", "s", "s", { noremap = true })
vim.keymap.set("v", "S", "S", { noremap = true })
