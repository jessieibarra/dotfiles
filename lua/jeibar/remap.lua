vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Move highlighted text up or down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Bring line below to the end of current line
vim.keymap.set("n", "J", "mzJ`z")

-- Keep cursor in the middle of screen when scrolling up or down with Ctrl + d/u
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- chmod + x
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Search and replace for word at cursor location
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Yank selection to global copy buffer
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])
-- Yank current line to global copy buffer
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- telescope
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>of', builtin.oldfiles, { desc = 'Telescope old files' })
vim.keymap.set('n', '<leader>gs', builtin.grep_string, { desc = 'Telescope grep current string' })
