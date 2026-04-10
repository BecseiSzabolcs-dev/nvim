vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)

-- save files
local function save_with_persistence()
  -- Get the current mode
  local mode = vim.api.nvim_get_mode().mode

  -- If we are in Insert mode, we need to temporarily exit to run the command
  -- Using <cmd> prevents the screen from flickering or moving the cursor unnecessarily
  if mode:find 'i' then
    vim.cmd 'stopinsert'
    vim.cmd 'write'
    vim.cmd 'startinsert'
  elseif mode:find 'v' or mode:find 'V' or mode:find '\22' then
    -- Handle Visual modes ( \22 is Ctrl-V / Visual Block)
    -- We escape to normal, save, then re-enter visual mode with 'gv'
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Esc>', true, false, true), 'n', true)
    vim.cmd 'write'
    vim.cmd 'normal! gv'
  else
    -- If already in Normal mode, just save
    vim.cmd 'write'
  end
end

-- Map the function to Ctrl+s for Normal, Insert, and Visual modes
vim.keymap.set({ 'n', 'i', 'v' }, '<C-s>', save_with_persistence, { desc = 'Save file and keep mode' })
-- remove space normal function when in visual or normal mode
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Crtl+Q exit from neovim
vim.keymap.set({ 'i', 'v', 'n', 't' }, '<C-q>', ':wqa <CR>', opts)

-- Exit terminal mode with Escape
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]])

-- Vertical scroll and center
vim.keymap.set('n', '<C-d>', '<C-d>zz', opts)
vim.keymap.set('n', '<C-u>', '<C-u>zz', opts)

-- Find and center
vim.keymap.set('n', 'n', 'nzzzv', opts)
vim.keymap.set('n', 'N', 'Nzzzv', opts)

-- Buffers
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>x', ':bdelete!<CR>', opts) -- close buffer
vim.keymap.set('n', '<leader>nb', ':enew <CR>', opts) -- new buffer

-- Window management
vim.keymap.set('n', '<leader>v', '<C-w>v', opts) -- split window vertically
vim.keymap.set('n', '<leader>h', '<C-w>s', opts) -- split window horizontally
vim.keymap.set('n', '<leader>se', '<C-w>=', opts) -- make split windows equal width & height
vim.keymap.set('n', '<leader>xs', ':close<CR>', opts) -- close current split window

-- Navigate between splits
vim.keymap.set('n', '<C-k>', ':wincmd k<CR>', opts)
vim.keymap.set('n', '<C-j>', ':wincmd j<CR>', opts)
vim.keymap.set('n', '<C-h>', ':wincmd h<CR>', opts)
vim.keymap.set('n', '<C-l>', ':wincmd l<CR>', opts)

-- Tabs
vim.keymap.set('n', '<leader>to', ':tabnew<CR>', opts) -- open new tab
vim.keymap.set('n', '<leader>tx', ':tabclose<CR>', opts) -- close current tab
vim.keymap.set('n', '<leader>tn', ':tabn<CR>', opts) --  go to next tab
vim.keymap.set('n', '<leader>tp', ':tabp<CR>', opts) --  go to previous tab

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Show line diagnostics' })
vim.keymap.set('n', '<leader>k', vim.diagnostic.goto_prev, { desc = 'Go to previous diagnostic' })
vim.keymap.set('n', '<leader>j', vim.diagnostic.goto_next, { desc = 'Go to next diagnostic' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic list' })
