-- Set <Space> as the leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Disable netrw (recommended for nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Sync clipboard between macOS and NeoVim
vim.opt.clipboard = 'unnamedplus'

-- Enable 24-bit color (Vital for Ghostty/tmux setup)
vim.opt.termguicolors = true

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true -- Shows relative line number

-- Tab and indentation settings
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true -- Convert tabs to spaces
vim.opt.smartindent = true

-- Search settings
vim.opt.ignorecase = true
vim.opt.smartcase = true -- Search becomes case sensitive if you type an uppercase letter.
vim.opt.hlsearch = false -- Remove persistent highlight after searching

-- Faster update time for better responsiveness
vim.opt.updatetime = 250

-- ============ Bootstrapping Lazy.nvim ============
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        'git',
        'clone',
        '--filter=blob:none',
        'https://github.com/folke/lazy.nvim.git',
        '--branch=stable',
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- ============ Plugins ============
require('lazy').setup({
    -- Theme: Catppuccin/mocha
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        priority = 1000,
        config = function()
            require('catppuccin').setup({ flavour = 'mocha' })
            vim.cmd.colorscheme('catppuccin')
        end,
    },

    -- Fuzzy Finder: Telescope
    {
        'nvim-telescope/telescope.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' },
        config = function()
            local builtin = require('telescope.builtin')
            vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find Files' })
            vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Search text in project' })
            vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Switch open buffers' })
        end,
    },
    
    -- Syntax Highlighting: Treesitter
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'master',
        build = ':TSUpdate',
        config = function()
            require('nvim-treesitter.configs').setup({
                ensure_installed = { 'lua', 'vim', 'bash', 
                'json', 'markdown', 'python', 'java', 'typescript',
                'rust', 'c', 'cpp'
                },
                auto_install = true,
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },

    -- File Explorer: Nvim-Tree
    {
        'nvim-tree/nvim-tree.lua',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('nvim-tree').setup({
                view = { width = 32 },
            })
            vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle File Explorer' })
        end,
    },

    -- Statusline: Lualine
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup({
                options = { theme = 'auto' },
            })
        end,
    },
})
