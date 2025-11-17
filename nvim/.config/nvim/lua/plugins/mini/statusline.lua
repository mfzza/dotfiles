local function get_attached_lsps()
    local clients = vim.lsp.get_clients { bufnr = 0 } -- Use the updated API
    if vim.tbl_isempty(clients) then
        return ''
    end
    local client_names = {}
    for _, client in pairs(clients) do
        table.insert(client_names, client.name)
    end
    return table.concat(client_names, ', ')
end

return {
    require('mini.statusline').setup { -- [[[
        content = {
            active = function()
                local mode, mode_hl = MiniStatusline.section_mode { trunc_width = 75 }
                local git = MiniStatusline.section_git { trunc_width = 40 }
                local diff = MiniStatusline.section_diff { trunc_width = 75 }
                local diagnostics = MiniStatusline.section_diagnostics { trunc_width = 75 }
                local lsp = MiniStatusline.section_lsp { trunc_width = 75 }
                local filename = MiniStatusline.section_filename { trunc_width = 9999 }
                local location = '%2l:%-2v  %P  %h'
                local lsp_client = get_attached_lsps()

                return MiniStatusline.combine_groups {
                    { hl = mode_hl, strings = { filename } },
                    { hl = mode, strings = { location } },
                    -- { hl = mode_hl, strings = { location } },
                    '%=', -- End left alignment
                    { hl = 'MiniStatuslineInactive', strings = { diagnostics } },
                    { hl = 'MiniStatuslineDevinfo', strings = { lsp, lsp_client } },
                    '%<', -- Mark general truncate point
                    { hl = mode_hl, strings = { diff, git } },
                }
            end,
        },
    }, -- ]]]
}
