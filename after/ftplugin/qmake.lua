-- qmake project files use # comments and make-like continuation lines.
vim.bo.commentstring = "# %s"
vim.bo.comments = ":#"
vim.opt_local.formatoptions:remove({ "c", "r", "o" })
vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4
vim.opt_local.tabstop = 4
