return {
    'nvim-telescope/telescope.nvim',
    branch = '0.1.x',
    lazy = true,
    dependencies = {
        'nvim-lua/plenary.nvim',
        {
            'nvim-telescope/telescope-fzf-native.nvim',
            build = 'make',
            cond = function()
                return vim.fn.executable 'make' == 1
            end,
        },
        { 'nvim-telescope/telescope-ui-select.nvim' },
    },
    config = function()
        require('telescope').load_extension 'fzf'
        require('telescope').load_extension 'ui-select'
        require('telescope').setup {
            defaults = {
                layout_strategy = 'horizontal',
                layout_config = { height = 0.95, width = 0.95 },
            },
        }
    end,
    keys = {
        -- find
        { '<leader>fb', ':Telescope buffers<CR>', desc = '[f]ind [b]uffers' },
        { '<leader>fs', ':Telescope find_files<CR>', desc = '[f]ile [s]earch' },
        { '<leader>fg', ':Telescope git_files<CR>', desc = '[f]ind [g]it Files' },
        { '<leader>fr', ':Telescope oldfiles<CR>', desc = '[f]ind [o]ld files' },

        -- search
        { '<leader>s/', ':Telescope current_buffer_fuzzy_find prompt_title="grep_here" theme=ivy previewer=false<CR>', desc = '[s]earch in [/] buffer' },
        { '<leader>s?', ':Telescope live_grep grep_open_files=true prompt_title="grep_open_files"<CR>', desc = '[s]earch in open files [?]' },
        { '<leader>sg', ':Telescope live_grep<CR>', desc = '[s]earch by [g]rep' },
        { '<leader>sw', ':Telescope grep_string<CR>', desc = '[s]earch current [w]ord' },
        { '<leader>sr', ':Telescope resume<CR>', desc = '[s]earch [r]esume' },

        -- neovim
        { '<leader>sv"', ':Telescope registers<CR>', desc = '[s]earch neo[v]im ["]registers' },
        { '<leader>svC', ':Telescope commands<CR>', desc = '[s]earch neo[v]im [C]ommands' },
        { '<leader>svc', ':Telescope command_history<CR>', desc = '[s]earch neo[v]im [c]ommand history' },
        { '<leader>sva', ':Telescope autocommands<CR>', desc = '[s]earch neo[v]im [a]utocommands' },
        { '<leader>svs', ':Telescope search_history<CR>', desc = '[s]earch neo[v]im [s]earch history' },
        { '<leader>svd', ':Telescope diagnostics<CR>', desc = '[s]earch neo[v]im [d]diagnostics' },
        { '<leader>svh', ':Telescope help_tags<CR>', desc = '[s]earch neo[v]im [h]elp' },
        { '<leader>svH', ':Telescope highlights<CR>', desc = '[s]earch neo[v]im [H]ighlights' },
        { '<leader>svj', ':Telescope jumplist<CR>', desc = '[s]earch neo[v]im [j]umps' },
        { '<leader>svk', ':Telescope keymaps<CR>', desc = '[s]earch neo[v]im [k]eymaps' },
        { '<leader>svl', ':Telescope loclist<CR>', desc = '[s]earch neo[v]im [l]ocation list' },
        { '<leader>svM', ':Telescope man_pages<CR>', desc = '[s]earch neo[v]im [M]an pages' },
        { '<leader>svm', ':Telescope marks<CR>', desc = '[s]earch neo[v]im [m]arks' },
        { '<leader>svq', ':Telescope quickfix<CR>', desc = '[s]earch neo[v]im [q]uickfix' },
        { '<leader>svQ', ':Telescope quickfixhistory<CR>', desc = '[s]earch neo[v]im [Q]uickfix history' },
        { '<leader>svt', ':Telescope colorscheme<CR>', desc = '[s]earch neo[v]im [t]hemes' },
        { '<leader>svf', ':Telescope filetypes<CR>', desc = '[s]earch neo[v]im [f]iletypes' },
        { '<leader>svo', ':Telescope vim_options<CR>', desc = '[s]earch neo[v]im [o]ptions' },
        { '<leader>svp', ':Telescope spell_suggest<CR>', desc = '[s]earch neo[v]im s[p]ell' },

        -- lsp
        { 'gd', ':Telescope lsp_definitions<CR>', desc = 'LSP: Goto Definition' },
        { 'gr', ':Telescope lsp_references<CR>', desc = 'LSP: Goto Definition' },
        { 'gI', ':Telescope lsp_implementations<CR>', desc = 'LSP: Goto Implementation' },
        { "gD", ':Telescope lsp_declarations<CR>', desc = "LSP: Goto Declaration" },
        { "<leader>cd", ':Telescope lsp_type_definitions<CR>', desc = "LSP: [c]ode type [d]efinition" },
        { "<leader>ssb", ':Telescope lsp_document_symbols<CR>', desc = "LSP:  Symbols (buffer)" },
        { "<leader>ssw", ':Telescope lsp_dynamic_workspace_symbols<CR>', desc = "LSP:  Symbols (workspace)" },


        -- misc
        { '<leader>st', ':Telescope builtin<CR>', desc = '[s]earch [t]elescope builtin' },
    },
}
