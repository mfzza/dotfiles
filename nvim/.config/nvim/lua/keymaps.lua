local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
-- map('n', '[d', vim.diagnostic.goto_prev, { desc = 'Go to previous [D]iagnostic message' })
-- map('n', ']d', vim.diagnostic.goto_next, { desc = 'Go to next [D]iagnostic message' })
-- map('n', '<leader>xq', vim.diagnostic.setloclist, { desc = '[q]uickfix List' })

-- Exit terminal mode with double esc
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Remap for dealing with word wrap
map({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { desc = 'Down', expr = true, silent = true })
map({ 'n', 'x' }, '<Down>', "v:count == 0 ? 'gj' : 'j'", { desc = 'Down', expr = true, silent = true })
map({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { desc = 'Up', expr = true, silent = true })
map({ 'n', 'x' }, '<Up>', "v:count == 0 ? 'gk' : 'k'", { desc = 'Up', expr = true, silent = true })

-- keep cursor in center
map('n', 'J', "mzJ'z")
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- keep original yanked when pasted
map('x', 'gP', '"_dP')

-- yanked and delete text to clipboard
map('n', 'gy', '"+y')
map('v', 'gy', '"+y')
map('n', 'gY', '"+Y')
-- map('n', 'gd', '"+d')
-- map('v', 'gd', '"+d')
map('n', 'gp', '"+p', { desc = 'Paste from system clipboard' })
-- - Paste in Visual with `P` to not copy selected text (`:h v_P`)
map('x', 'gp', '"+P', { desc = 'Paste from system clipboard' })

-- Move Lines
map('n', '<M-j>', '<cmd>m .+1<cr>==', { desc = 'Move down' })
map('n', '<M-k>', '<cmd>m .-2<cr>==', { desc = 'Move up' })
-- map('i', '<M-j>', '<esc><cmd>m .+1<cr>==gi', { desc = 'Move down' })
-- map('i', '<M-k>', '<esc><cmd>m .-2<cr>==gi', { desc = 'Move up' })
map('v', '<M-j>', ":m '>+1<cr>gv=gv", { desc = 'Move down' })
map('v', '<M-k>', ":m '<-2<cr>gv=gv", { desc = 'Move up' })

-- move with alt+{hjkl} in command, insert, terminal mode
map('c', '<M-h>', '<Left>', { silent = false, desc = 'Left' })
map('c', '<M-l>', '<Right>', { silent = false, desc = 'Right' })
-- Don't `noremap.set` in insert mode to have these keybindings behave exactly
-- like arrows (crucial inside TelescopePrompt)
map('i', '<M-h>', '<Left>', { noremap = false, desc = 'Left' })
map('i', '<M-j>', '<Down>', { noremap = false, desc = 'Down' })
map('i', '<M-k>', '<Up>', { noremap = false, desc = 'Up' })
map('i', '<M-l>', '<Right>', { noremap = false, desc = 'Right' })
map('t', '<M-h>', '<Left>', { desc = 'Left' })
map('t', '<M-j>', '<Down>', { desc = 'Down' })
map('t', '<M-k>', '<Up>', { desc = 'Up' })
map('t', '<M-l>', '<Right>', { desc = 'Right' })

map('x', 'g/', '<esc>/\\%V', { silent = false, desc = 'Search inside visual selection' })


-- Duplicate a line or block and comment out
map('n', 'yc', 'yygccp', { remap = true })
map('v', 'yc', 'ygvgc`>p', { remap = true })

map('n', 'yp', 'yyp', { remap = true })
map('v', 'yp', 'y`>p', { remap = true })

-- quit buffer but this one
map('n', '<leader>qb', '<cmd>%bd|e#<cr>', { desc = '[q]uit other [b]uffer' })

-- [[ from lazyvim ]]
-- Resize window using <ctrl> arrow keys
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase Window Height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease Window Height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease Window Width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase Window Width' })

-- Add undo break-points
map('i', ',', ',<c-g>u')
map('i', '.', '.<c-g>u')
map('i', ';', ';<c-g>u')

-- save file
-- map({ 'i', 'x', 'n', 's' }, '<C-s>', '<cmd>w<cr><esc>', { desc = 'Save File' })

-- better indenting
map('v', '<', '<gv')
map('v', '>', '>gv')

-- quit
map('n', '<leader>qa', '<cmd>qa<cr>', { desc = '[q]uit [a]ll' })

-- tab
map('n', '<leader><tab>l', '<cmd>tablast<cr>', { desc = 'Last Tab' })
map('n', '<leader><tab>o', '<cmd>tabonly<cr>', { desc = 'Close Other Tabs' })
map('n', '<leader><tab>f', '<cmd>tabfirst<cr>', { desc = 'First Tab' })
map('n', '<leader><tab><tab>', '<cmd>tabnew<cr>', { desc = 'New Tab' })
map('n', ']<tab>', '<cmd>tabnext<cr>', { desc = 'Next Tab' })
map('n', '[<tab>', '<cmd>tabprevious<cr>', { desc = 'Previous Tab' })
map('n', '<leader><tab>d', '<cmd>tabclose<cr>', { desc = 'Close Tab' })

local function toggle()
    local toggles = {
        ["true"] = "false",
        ["True"] = "False",
        ["always"] = "never",
        ["yes"] = "no",
        ["on"] = "off",
        ["horizontal"] = "vertical",
        ["top"] = "bottom",
        -- ...
    }

    local cword = vim.fn.expand("<cword>")
    local newWord
    for word, opposite in pairs(toggles) do
        if cword == word then newWord = opposite end
        if cword == opposite then newWord = word end
    end
    if newWord then
        local prevCursor = vim.api.nvim_win_get_cursor(0)
        vim.cmd.normal { '"_ciw' .. newWord, bang = true }
        vim.api.nvim_win_set_cursor(0, prevCursor)
    end
end

map('n', 'gb', toggle, { desc = 'Toggle word' })
