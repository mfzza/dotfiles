vim.opt.number = true
vim.opt.mouse = 'a'
vim.opt.showmode = false
vim.opt.scrolloff = 4
vim.opt.relativenumber = true
vim.opt.confirm = true
vim.opt.laststatus = 3
-- vim.opt.cmdheight = 0
vim.opt.shell = '/usr/bin/fish'

-- Enable break indent
vim.opt.breakindent = true
vim.opt.smartindent = true

-- Save undo history
vim.opt.undofile = true
vim.opt.writebackup = false

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.signcolumn = 'yes' -- Keep signcolumn (part that show git gutter, etc)

vim.opt.updatetime = 250 -- Decrease update time

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.inccommand = 'split' -- Preview substitutions live, as you type!
vim.opt.virtualedit = 'block' -- able to move where no actual characters in (v)block mode
vim.opt.infercase = true -- more completion options
vim.opt.splitkeep = 'screen' -- keep text when resize

-- tab
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

vim.opt.conceallevel = 1
-- vim.o.winborder = 'double'
vim.o.termguicolors = true

-- Treesitter folding
-- vim.opt.foldmethod = 'expr'
-- vim.opt.foldexpr = 'nvim_treesitter#foldexpr()'
-- vim.opt.foldlevelstart = 99
-- vim.opt.cmdheight = 0

-- vim.opt.statusline = "%f %h%m%r %P %-14.(%l,%c%V%)"


-- Prepend mise shims to PATH
-- vim.env.PATH = vim.env.HOME .. '/.local/share/mise/shims:' .. vim.env.PATH

if vim.g.neovide then
    -- vim.g.neovide_scroll_animation_length = 0.0
    vim.g.neovide_opacity = 0.8
    -- vim.g.neovide_underline_stroke_scale = 4.0
    -- system clipboard
    vim.api.nvim_set_keymap('n', '<sc-v>', '"+P', { noremap = true, silent = true })
    vim.api.nvim_set_keymap('v', '<sc-v>', '"+P', { noremap = true, silent = true })
    vim.api.nvim_set_keymap('c', '<sc-v>', '<C-o>l<C-o>"+<C-o>P<C-o>l', { noremap = true, silent = true })
    vim.api.nvim_set_keymap('i', '<sc-v>', '<ESC>"+Pli', { noremap = true, silent = true })
    vim.api.nvim_set_keymap('t', '<sc-v>', '<C-\\><C-n>"+Pi', { noremap = true, silent = true })
end
