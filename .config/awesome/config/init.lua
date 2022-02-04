terminal = "x-terminal-emulator"
editor = os.getenv("EDITOR") or "vi"
editor_cmd = terminal .. " -e " .. editor

modkey = "Mod4"

require("config.bound")
require("config.client")
require("config.layout")
require("config.ruled")
require("config.signals")
