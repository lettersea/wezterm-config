-- Shell 配置

local platform = require 'lib.platform'

local module = {}

if platform.is_windows then
  module = require 'config.os.windows'
end

return module
