vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Use explicit filetypes for qmake, Qt Designer XML, and JSON .info files.
vim.filetype.add({ extension = { pro = "qmake", pri = "qmake", ui = "xml", info = "json" } })

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.lazy")
require("core.lsp")
