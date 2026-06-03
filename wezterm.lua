-- Pull in the wezterm API
local wezterm = require 'wezterm'
local utils = require 'lib.utils'

local config = wezterm.config_builder()

-- 加载外观配置
local appearance = require 'config.appearance'
-- 随机加载wezterm内置的配色方案
appearance.random_scheme()
utils.use_config(config, appearance.config)

-- 加载 Shell 配置
local shell = require 'config.shell'
utils.use_config(config, shell)

-- 加载字体配置
local font = require 'config.font'
utils.use_config(config, font)

return config
