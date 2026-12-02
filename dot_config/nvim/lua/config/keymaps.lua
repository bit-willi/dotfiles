local map = vim.keymap.set

local function explorer()
  require("neo-tree.command").execute({
    action = "toggle",
    source = "filesystem",
    position = "left",
    dir = vim.uv.cwd(),
  })
end

-- Restore the compact navigation layer from the previous configuration.
map("n", "<leader>fs", explorer, { desc = "File browser" })
map("n", "<leader>tt", "<cmd>tabnew<cr>", { desc = "New tab" })
map("n", "<leader>tn", "<cmd>tabnext<cr>", { desc = "Next tab" })
map("n", "<leader>tp", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>sH", "<cmd>split<cr>", { desc = "Horizontal split" })

-- Keep the Telescope shortcuts from the previous setup. Commands lazy-load
-- Telescope on first use, so startup stays just as quick.
map("n", "<leader>sf", "<cmd>Telescope find_files<cr>", { desc = "Search files in cwd" })
map("n", "<leader>sh", "<cmd>Telescope help_tags<cr>", { desc = "Search help tags" })
map("n", "<leader>sw", "<cmd>Telescope grep_string<cr>", { desc = "Search word under cursor" })
map("n", "<leader>sg", "<cmd>Telescope live_grep<cr>", { desc = "Grep files in cwd" })
map("n", "<leader>sb", "<cmd>Telescope buffers<cr>", { desc = "Search buffers" })
map("n", "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", { desc = "Search current buffer" })

map("n", "<Esc><Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<C-u>", "<C-u>zz")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-i>", "<C-i>zz")
map("n", "<C-o>", "<C-o>zz")
map("n", "n", "nzz")
map("n", "N", "Nzz")
map("n", "*", "*zz")
map("n", "#", "#zz")
map("n", "%", "%zz")

map("v", "D", '"_d<Esc>', { desc = "Delete without yanking" })
map("v", "J", ":<C-u>silent! '<,'>move+<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":<C-u>silent! '<,'>move-2<cr>gv=gv", { desc = "Move selection up" })

map("n", "<Left>", "<cmd>vertical resize +5<cr>", { silent = true, desc = "Widen split" })
map("n", "<Right>", "<cmd>vertical resize -5<cr>", { silent = true, desc = "Narrow split" })
map("n", "<Up>", "<cmd>resize +5<cr>", { silent = true, desc = "Raise split" })
map("n", "<Down>", "<cmd>resize -5<cr>", { silent = true, desc = "Lower split" })
