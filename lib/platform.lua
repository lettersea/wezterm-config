-- 所属系统平台

local wezterm = require 'wezterm'

local function match_platform(target)
  local platform = wezterm.target_triple
  return platform:find(target, 1, true) ~= nil
end

local is_windows = match_platform 'windows'
local is_linux = match_platform 'linux'
local is_mac = match_platform 'apple'

return {
  os = is_windows and 'windows' or is_linux and 'linux' or is_mac and 'mac' or 'unknown',
  is_windows = is_windows,
  is_linux = is_linux,
  is_mac = is_mac,
}
