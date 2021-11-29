local context = require('nvim-lsp-installer.installers.context')
local path = require('nvim-lsp-installer.path')
local platform = require('nvim-lsp-installer.platform')
local server = require('nvim-lsp-installer.server')
local std = require('nvim-lsp-installer.installers.std')

local server_name = 'apexls'
local root_dir = server.get_server_root_path(server_name)

local function get_cmd()
  local executable = vim.env.JAVA_HOME and path.concat({ vim.env.JAVA_HOME, 'bin', 'java' }) or 'java'
  local jar = vim.fn.expand(path.concat({ root_dir, 'plugins', 'apex-jorje-lsp.jar' }))

  return {
    platform.is_win and ('%s.exe'):format(executable) or executable,
    '-jar',
    jar,
  }
end

local apexls = server.Server:new {
  name = server_name,
  root_dir = root_dir,
  languages = { 'apex', 'apexcode' },
  homepage = 'https://developer.salesforce.com/tools/vscode/en/apex/language-server',
  installer = {
    std.ensure_executables({
      { 'java', 'java is required to run the apex language server.' },
    }),
    std.download_file('https://github.com/forcedotcom/salesforcedx-vscode/raw/develop/packages/salesforcedx-vscode-apex/out/apex-jorje-lsp.jar', 'apex-jorje-lsp.jar'),
  },
  default_options = {
    cmd = get_cmd(),
  },
}

return {
  server = apexls
}

