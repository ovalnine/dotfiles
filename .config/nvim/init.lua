vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.o.background = "light"

-- enable line numbers (relative)
vim.opt.nu = true
vim.opt.relativenumber = true

-- indenting
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- whitespaces
vim.opt.list = true
vim.opt.listchars:append {
	tab = "-> ",
	space = "·",
}

-- no line wrap
vim.opt.wrap = false

-- only highlight on search
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- nice colors
vim.opt.termguicolors = true
vim.opt.cursorline = true

vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "120"

-- spelling
vim.opt.spelllang = 'en_us'
vim.opt.spell = true

-- remappings
-- move highlighted lines
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- keep cursor on J
vim.keymap.set("n", "J", "mzJ`z")

-- keep cursor centered while moving
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-o>", "<C-o>zz")
vim.keymap.set("n", "<C-i>", "<C-i>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- keep pasted word
vim.keymap.set("x", "p", "\"_dP")

-- clipboard
vim.keymap.set("n", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("n", "<leader>Y", "\"+Y")
vim.keymap.set("n", "<leader>p", "\"+p")
vim.keymap.set("v", "<leader>p", "\"+p")
vim.keymap.set("n", "<leader>P", "\"+P")

-- packages/lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
  -- colorscheme
  { 'nyoom-engineering/oxocarbon.nvim' },
  -- status line
  { 'nvim-lualine/lualine.nvim', dependencies = { 'nvim-tree/nvim-web-devicons' } },
  -- telescope
  { 'nvim-telescope/telescope.nvim', dependencies = { 'nvim-lua/plenary.nvim' } },
  { 'nvim-telescope/telescope-file-browser.nvim', dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" } },
  -- treesitter (easy mode)
  { 'nvim-treesitter/nvim-treesitter', lazy = false, branch = 'main', build = ':TSUpdate' },
  -- zen mode
  { 'folke/zen-mode.nvim' },
  -- lisp
  { 'gpanders/nvim-parinfer' },
  -- rainbow delimiters
  { 'HiPhish/rainbow-delimiters.nvim' },
  -- lsp completion
  { 'neovim/nvim-lspconfig' },
  { 'hrsh7th/cmp-nvim-lsp' },
  { 'hrsh7th/cmp-buffer' },
  { 'hrsh7th/cmp-path' },
  { 'hrsh7th/cmp-cmdline' },
  { 'hrsh7th/nvim-cmp' },
  { 'L3MON4D3/LuaSnip' },
  { 'saadparwaiz1/cmp_luasnip' },
  { 'williamboman/mason.nvim' },
  { 'williamboman/mason-lspconfig.nvim' },
}

require("lazy").setup(plugins)

-- coloscheme
vim.cmd[[colorscheme oxocarbon]]
-- status line
require('lualine').setup()
-- treesitter
require('nvim-treesitter').setup()
require('nvim-treesitter').install { 'lua', 'c' }
require('nvim-treesitter').update()
-- telescope
local telescope = require('telescope')
local builtin = require('telescope.builtin')
telescope.setup {
  extensions = {
    file_browser = {
      collapse_dirs = true,
      grouped = true,
      respect_gitignore = true,
      depth = false,
    },
  },
}

-- Files
vim.keymap.set('n', '<leader>ff', builtin.find_files, {}) -- Find files (all)
vim.keymap.set('n', '<leader>fg', builtin.git_files, {}) -- Find files (git)
-- Search
vim.keymap.set('v', '<leader>ss', builtin.grep_string, {}) -- Search in files (all)
vim.keymap.set('n', '<leader>ss', builtin.live_grep, {}) -- Search in files selected word (all)
-- Buffers
vim.keymap.set('n', '<leader>bb', builtin.buffers, {}) -- Find current buffers
vim.keymap.set('n', '<leader>bo', builtin.oldfiles, {}) -- Find old buffers
-- LSP
vim.keymap.set('n', '<leader>lr', builtin.lsp_references, {}) -- List references
vim.keymap.set('n', '<leader>ld', builtin.diagnostics, {}) -- List diagnostics
-- Git
vim.keymap.set('n', '<leader>gc', builtin.git_commits, {}) -- List git commits of branch
vim.keymap.set('n', '<leader>gf', builtin.git_bcommits, {}) -- List git commits for current file (buffer)
vim.keymap.set('n', '<leader>gb', builtin.git_branches, {}) -- List git branches
vim.keymap.set('n', '<leader>gg', builtin.git_status, {}) -- List git changes (status)
vim.keymap.set('n', '<leader>gs', builtin.git_stash, {}) -- List git stash
-- Explore
telescope.load_extension("file_browser")
vim.keymap.set('n', '<leader>ee', telescope.extensions.file_browser.file_browser, { noremap = true })

-- Setup nvim-cmp
local cmp = require 'cmp'
local luasnip = require 'luasnip'
cmp.setup({
  snippet = {
    -- REQUIRED - you must specify a snippet engine
    expand = function(args)
      luasnip.lsp_expand(args.body) -- For `luasnip` users.
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(), -- Shows on insert mode only
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = false }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = 'buffer' } }
})
-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({ { name = 'path' } }, { { name = 'cmdline' } })
})

-- Set up lspconfig.
require('mason').setup({})
require('mason-lspconfig').setup({
  ensure_installed = { 'lua_ls', 'clangd' },
  handlers = {
    default_setup = function(server)
      require('lspconfig')[server].setup({
        require('cmp_nvim_lsp').default_capabilities(),
      })
    end
  },
})
