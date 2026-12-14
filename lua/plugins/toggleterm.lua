return {
    'akinsho/toggleterm.nvim',
    version = "*",
    opts = {
        open_mapping = [[<c-\>]],
        autochdir = true,
        --[[ things you want to change go here]]
    },
    config = function(_, opts)
        require('toggleterm').setup(opts)

        local Terminal = require('toggleterm.terminal').Terminal
        local term

        function _toggleterm()
            local dir = vim.fn.expand('%:p:h')
            if dir == '' or vim.fn.isdirectory(dir) == 0 then
                dir = vim.fn.getcwd()
            end
            if term then
                term:change_dir(dir)
            else
                term = Terminal:new({ dir = dir })
            end
            term:toggle()
        end

        vim.keymap.set({ 'n', 't' }, [[<C-S-\>]], function() _toggleterm() end, { noremap = true, silent = true })
    end,
}
