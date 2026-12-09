-- claudecode.nvim
-- Claude Code IDE integration (same protocol as the VS Code extension).
-- Claude runs outside Neovim: start `claude` in another pane and use /ide.

vim.pack.add { 'https://github.com/coder/claudecode.nvim' }

require('claudecode').setup {
  terminal = { provider = 'none' },
}

local map = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { desc = desc }) end

map('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', 'Add current [B]uffer')
map('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>', '[S]end selection to Claude')
map('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', '[A]ccept diff')
map('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', '[D]eny diff')

local ok, wk = pcall(require, 'which-key')
if ok then wk.add { { '<leader>a', group = '[A]I/Claude Code', mode = { 'n', 'v' } } } end
