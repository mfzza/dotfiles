local function opposite_jump()
    MiniJump.state.backward = not MiniJump.state.backward
    MiniJump.smart_jump()
    MiniJump.state.backward = not MiniJump.state.backward
end
vim.keymap.set({ 'n' }, ',', opposite_jump, { noremap = true })
return {

    require('mini.jump').setup {
        delay = { highlight = 50 },
    },
}
