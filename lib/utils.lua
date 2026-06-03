-- 工具函数

local wezterm = require 'wezterm'
local module = {}

-- 将模块配置应用到主配置中
function module.use_config(config, module_config)
  for key, value in pairs(module_config) do
    config[key] = value
  end
end

return module
