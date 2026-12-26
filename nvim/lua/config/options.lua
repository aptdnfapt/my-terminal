-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- OSC52 clipboard for SSH/tmux
if vim.env.SSH_TTY then
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
      ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
      ["+"] = function()
        return vim.split(vim.fn.getreg("+"), "\n", { plain = true })
      end,
      ["*"] = function()
        return vim.split(vim.fn.getreg("*"), "\n", { plain = true })
      end,
    },
  }
  vim.opt.clipboard:append("unnamedplus")
end
