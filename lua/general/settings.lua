local g = vim.g
local opt = vim.opt

-- Map leader to space
g.mapleader = " "
g.maplocalleader = " "

-- Performance settings
opt.ttimeoutlen = 30
opt.updatetime = 300

-- Set shell
opt.shell = "fish"

opt.number = true
opt.relativenumber = false

-- Cursor
opt.cursorline = true
--opt.guicursor =
--  "n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor,t:block-blinkon500-blinkoff500-TermCursor"
opt.guicursor = "a:block-Cursor,t:block-blinkon500-blinkoff500-TermCursor"

-- Enable undo file
opt.undofile = true

-- Indentation (global defaults; after/ftplugin/*.vim override with setlocal)
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = -1 -- follow shiftwidth, so ftplugin values apply too
opt.expandtab = true
opt.smarttab = true
opt.autoindent = true
-- opt.smartindent = true

-- Backspace Indentation
opt.backspace = { "indent", "eol", "start" }

-- Disable viminfo
opt.viminfo = ""
opt.viminfofile = "NONE"

-- Auto-reload files changed outside of Neovim
opt.autoread = true

-- Misc
opt.scrolloff = 5
opt.ignorecase = true
opt.smartcase = true
opt.mouse = "a"
opt.backup = false
opt.wrap = false
opt.swapfile = false
opt.cmdheight = 2

-- Splitting
opt.splitbelow = true
opt.splitright = true

opt.colorcolumn = "80"

opt.hidden = true

--opt.conceallevel = 2

-- Folds
opt.foldcolumn = "auto"
opt.fillchars = {
  vert = "│", -- alternatives │
  fold = " ",
  eob = " ", -- suppress ~ at EndOfBuffer
  diff = "╱", -- alternatives = ⣿ ░ ─
  msgsep = "‾",
  foldopen = "▾",
  foldsep = "│",
  foldclose = "▸",
}

opt.clipboard = "unnamedplus"

opt.path:append("**")
opt.wildmenu = true
opt.wildmode = "longest:full,full"
opt.wildignore = "*/node_modules/*, */.git/*,*/dist/*,*.pyc"
opt.wildoptions = "fuzzy,pum,tagfile"
