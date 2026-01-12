local opts   = { noremap = true,  silent = true }
local t_opts = {                   silent = true }

-- ── cleanup: free <leader>/ if anything else mapped it (e.g., telescope)
pcall(vim.keymap.del, "n", "<leader>/")
pcall(vim.keymap.del, "x", "<leader>/")
pcall(vim.keymap.del, "v", "<leader>/")

-- ========== useful commands ==========
vim.keymap.set('n', '<leader><Space>', '<cmd>nohlsearch<cr>', opts)

-- make <leader>e toggle Neo-tree
vim.keymap.set('n', '<leader>e', '<cmd>Neotree toggle<cr>', opts)

-- (optional) keep your quick :so
vim.keymap.set('n', '<leader>p', '<cmd>so<cr>', opts)

-- ========== comments (<leader>/) ==========
-- requires numToStr/Comment.nvim
-- normal: toggle current line
vim.keymap.set('n', '<leader>/', '<Plug>(comment_toggle_linewise_current)', { silent = true, noremap = false })
-- visual: toggle selection
vim.keymap.set('x', '<leader>/', '<Plug>(comment_toggle_linewise_visual)',  { silent = true, noremap = false })

-- If you also want blockwise on the same key in visual mode, swap the previous line for:
-- vim.keymap.set('x', '<leader>/', '<Plug>(comment_toggle_blockwise_visual)', { silent = true, noremap = false })

-- ========== text manipulation ==========
vim.keymap.set('n', 'Y', 'yy', { noremap = true })       -- yank line
vim.keymap.set('v', '<', '<gv', opts)                     -- keep selection on indent
vim.keymap.set('v', '>', '>gv', opts)
vim.keymap.set('x', 'J', ":m '>+1<CR>gv=gv", opts)        -- move block
vim.keymap.set('x', 'K', ":m '<-2<CR>gv=gv", opts)
vim.keymap.set('x', '<A-j>', ":m '>+1<CR>gv=gv", opts)
vim.keymap.set('x', '<A-k>', ":m '<-2<CR>gv=gv", opts)
vim.keymap.set('v', 'p', '"_dP', opts)                    -- paste without clobbering

-- ========== window navigation ==========
-- <leader> + Arrows to move between splits
vim.keymap.set('n', '<leader><Up>',    '<C-w>k', opts)
vim.keymap.set('n', '<leader><Down>',  '<C-w>j', opts)
vim.keymap.set('n', '<leader><Left>',  '<C-w>h', opts)
vim.keymap.set('n', '<leader><Right>', '<C-w>l', opts)

-- keep your classic Ctrl-hjkl too (optional)
vim.keymap.set('n', '<C-h>', '<C-w>h', opts)
vim.keymap.set('n', '<C-j>', '<C-w>j', opts)
vim.keymap.set('n', '<C-k>', '<C-w>k', opts)
vim.keymap.set('n', '<C-l>', '<C-w>l', opts)

-- ========== window splitting ==========
-- <leader>h/j/k/l create splits in that direction
vim.keymap.set('n', '<leader>h', '<cmd>leftabove vsplit<cr>', opts)  -- split left
vim.keymap.set('n', '<leader>l', '<cmd>rightbelow vsplit<cr>', opts) -- split right
vim.keymap.set('n', '<leader>k', '<cmd>leftabove split<cr>', opts)   -- split above
vim.keymap.set('n', '<leader>j', '<cmd>rightbelow split<cr>', opts)  -- split below

-- (optional) you can keep the Ctrl-Arrow resizers, or remove them:
-- vim.keymap.set('n', '<C-Up>',    '<cmd>resize -2<cr>', opts)
-- vim.keymap.set('n', '<C-Down>',  '<cmd>resize +2<cr>', opts)
-- vim.keymap.set('n', '<C-Left>',  '<cmd>vertical resize -2<cr>', opts)
-- vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +2<cr>', opts)

-- ========== terminal navigation ==========
vim.keymap.set('t', '<C-\\>', '<C-\\><C-N>', t_opts)

