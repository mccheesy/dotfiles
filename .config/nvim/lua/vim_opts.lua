local opt = vim.opt

opt.mouse = 'a'

opt.hidden = true

-- Search defaults
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

opt.history = 5000
opt.relativenumber = true
opt.number = true
opt.cursorline = true

opt.splitright = true
opt.splitbelow = true

-- Set the behavior of tab
opt.autoindent = true
opt.cindent = true
opt.wrap = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true

opt.breakindent = true
opt.showbreak = string.rep(' ', 3)
opt.linebreak = true

opt.foldmethod = 'marker'
opt.foldlevel = 0
opt.modelines = 1

opt.belloff = 'all' -- Just turn the dang bell off

opt.clipboard = 'unnamedplus'

opt.inccommand = 'split'
opt.swapfile = false

