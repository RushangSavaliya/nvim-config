vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Use explicit filetypes for qmake projects and Qt Designer XML files.
vim.filetype.add({ extension = { pro = "qmake", pri = "qmake", ui = "xml" } })

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.lazy")
require("core.lsp")
