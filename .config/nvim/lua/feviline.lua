-- Adapted from the Evilline theme for Galaxyline
-- See: https://github.com/glepnir/galaxyline.nvim

-- from https://github.com/glepnir/galaxyline.nvim
local colors = {--{{{
  bg = '#202328',
  fg = '#bbc2cf',
  black = '#202328',
  skyblue = '#51afef',
  cyan = '#008080',
  green = '#98be65',
  oceanblue = '#081633',
  magenta = '#c678dd',
  orange = '#FF8800',
  red = '#ec5f67';
  violet = '#a9a1e1',
  white = '#bbc2cf',
  yellow = '#ECBE7B',
}--}}}
local mode_colors = {--{{{
  BLOCK = colors.skyblue,
  COMMAND = colors.magenta,
  ENTER = colors.cyan,
  INSERT = colors.green,
  LINES = colors.skyblue,
  MORE  = colors.cyan,
  NONE = colors.yellow,
  NORMAL = colors.red,
  OP = colors.red,
  REPLACE = colors.violet,
  SELECT = colors.orange,
  SHELL = colors.red,
  TERM = colors.red,
  UNKNOWN = colors.red,
  VISUAL = colors.skyblue,
  ['V-REPLACE'] = colors.violet
}--}}}
local mode_alias = {--{{{{{{
    ['n'] = "NORMAL",
    ['no'] = "OP",
    ['nov'] = "OP",
    ['noV'] = "OP",
    ['no'] = "OP",
    ['niI'] = "NORMAL",
    ['niR'] = "NORMAL",
    ['niV'] = "NORMAL",
    ['nt'] = "TERM",
    ['v'] = "VISUAL",
    ['vs'] = "VISUAL",
    ['V'] = "LINES",
    ['Vs'] = "LINES",
    [''] = "BLOCK",
    ['s'] = "BLOCK",
    ['s'] = "SELECT",
    ['S'] = "SELECT",
    [''] = "SELECT",
    ['i'] = "INSERT",
    ['ic'] = "INSERT",
    ['ix'] = "INSERT",
    ['R'] = "REPLACE",
    ['Rc'] = "REPLACE",
    ['Rv'] = "V-REPLACE",
    ['Rvc'] = "V-REPLACE",
    ['Rvx'] = "V-REPLACE",
    ['c'] = "COMMAND",
    ['cv'] = "COMMAND",
    ['r'] = "MORE",
    ['rm'] = "MORE",
    ['r?'] = "MORE",
    ['!'] = "SHELL",
    ['t'] = "TERM"
}--}}}}}}

require('feline').setup {
  colors = colors,
  preset = 'default',
  vi_mode_colors = mode_colors
}

