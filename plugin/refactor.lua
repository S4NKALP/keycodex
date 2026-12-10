add({
    'ThePrimeagen/refactoring.nvim',
})

require('refactoring').setup({})

-- One key talks to all four refactors: inline variable, extract variable,
-- inline function, extract function. `select_refactor` reads the current mode
-- itself, so normal mode acts on the cursor and visual mode on the selection.
-- The list is answered by the snacks picker (see plugin/snacks.lua).
vim.keymap.set({ 'n', 'x' }, '<leader>rf', function()
    require('refactoring').select_refactor()
end, { desc = 'Refactor (pick)' })
