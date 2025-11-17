-- extra keymap
return {
    require('mini.files').setup { -- [[[
        mappings = {
            go_in = '<M-l>',
            go_out = '<M-h>',
        },
        options = { use_as_default_explorer = false },
        windows = { preview = false },
    },

    vim.api.nvim_create_autocmd('User', {
        pattern = 'MiniFilesBufferCreate',
        callback = function(args)
            local map_buf = function(lhs, rhs)
                vim.keymap.set('n', lhs, rhs, { buffer = args.data.buf_id })
            end

            local show_dotfiles = true
            local filter_show = function()
                return true
            end
            local filter_hide = function(fs_entry)
                return not vim.startswith(fs_entry.name, '.')
            end
            local toggle_dotfiles = function()
                show_dotfiles = not show_dotfiles
                local new_filter = show_dotfiles and filter_show or filter_hide
                MiniFiles.refresh { content = { filter = new_filter } }
            end

            map_buf('<Esc>', MiniFiles.close)
            map_buf('<cr>', MiniFiles.go_in)
            map_buf('g.', toggle_dotfiles)
        end,
    }),
}
