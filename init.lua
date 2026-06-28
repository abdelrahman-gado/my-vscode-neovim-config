-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- clear search highlighting
vim.keymap.set('n', '<Esc>', ':nohlsearch<cr>')

-- general keymaps
vim.keymap.set({"n", "v"}, "<leader>fd", "<cmd>lua require('vscode').action('editor.action.formatDocument')<CR>")
vim.keymap.set({"n", "v"}, "gi", "<cmd>lua require('vscode').action('editor.action.goToImplementation')<CR>")

vim.keymap.set({"n", "v"}, "gr", "<cmd>lua require('vscode').action('editor.action.goToReferences')<CR>")

-- project manager keymaps
vim.keymap.set({"n", "v"}, "<leader>pa", "<cmd>lua require('vscode').action('projectManager.saveProject')<CR>")
vim.keymap
    .set({"n", "v"}, "<leader>po", "<cmd>lua require('vscode').action('projectManager.listProjectsNewWindow')<CR>")
vim.keymap.set({"n", "v"}, "<leader>pe", "<cmd>lua require('vscode').action('projectManager.editProjects')<CR>")

vim.keymap.set('n', 'gs', function()
    vim.fn.VSCodeNotify('workbench.action.gotoSymbol')
end, opts)

vim.keymap.set('n', '<leader>rw', function()
    vim.fn.VSCodeNotify('workbench.action.reloadWindow')
end, opts)

require('mini.surround').setup()
local cursors = require('vscode-multi-cursor')
-- add selection to next match
vim.keymap.set({'n', 'x', 'i'}, '<c-d>', function()
    cursors.addSelectionToNextFindMatch()
end)

-- add selection to previous match
vim.keymap.set({'n', 'x', 'i'}, '<cs-d>', function()
    cursors.addSelectionToPreviousFindMatch()
end)

-- add selection all matches
vim.keymap.set({'n', 'x', 'i'}, '<cs-l>', function()
    cursors.selectHighlights()
end)
