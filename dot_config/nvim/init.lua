require("config.lazy")

-- LazyVim sets its default leader while it initializes. Restore the original
-- one before loading the personal mappings below.
vim.g.mapleader = ","
vim.g.maplocalleader = " "
require("config.keymaps")
require("config.autocmds")
