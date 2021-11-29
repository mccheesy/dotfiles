
local colors = require('dracula').colors()

local mode_colors = {--{{{
  BLOCK = colors.bright_blue,
  COMMAND = colors.bright_magenta,
  ENTER = colors.cyan,
  INSERT = colors.green,
  LINES = colors.bright_blue,
  MORE  = colors.cyan,
  NONE = colors.yellow,
  NORMAL = colors.red,
  OP = colors.red,
  REPLACE = colors.purple,
  SELECT = colors.orange,
  SHELL = colors.red,
  TERM = colors.red,
  UNKNOWN = colors.red,
  VISUAL = colors.bright_blue,
  ['V-REPLACE'] = colors.purple
}--}}}

require('feline').setup {
  colors = colors,
  preset = 'default',
  vi_mode_colors = mode_colors
}

