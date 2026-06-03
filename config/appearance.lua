-- 外观配置

local wezterm = require 'wezterm'
local module = {}

-- 获取内置配色方案列表
local schemes = {}
for name, scheme in pairs(wezterm.color.get_builtin_schemes()) do
  table.insert(schemes, name)
end

-- 随机加载wezterm内置的配色方案
function module.random_scheme()
  wezterm.on('window-config-reloaded', function(window, pane)
    if not window:get_config_overrides() then
      local scheme = schemes[math.random(#schemes)]
      window:set_config_overrides {
        color_scheme = scheme,
      }
    end
  end)
end

module.config = {
  -- 标签栏样式
  enable_tab_bar = true,
  tab_bar_at_bottom = false,
  hide_tab_bar_if_only_one_tab = true,
  tab_max_width = 32,

  -- 透明效果
  window_background_opacity = 0.9,
  text_background_opacity = 1.0,

  -- 窗口装饰
  initial_cols = 120,
  initial_rows = 30,
  window_padding = {
    left = 8,
    right = 8,
    top = 6,
    bottom = 6,
  },
}

return module
