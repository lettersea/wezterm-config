-- windows 的 shell launcher 配置

return {
  -- exit_behavior 不生效，导致启动 powershell 频繁报警，暂时注释 default_prog
  -- default_prog = { 'powershell.exe', '-NoLogo' },
  exit_behavior = 'Close',
  clean_exit_codes = { 0, 130 },
  -- 新增tab显示启动菜单
  launch_menu = {
    {
      label = 'PowerShell',
      args = { 'powershell.exe', '-NoLogo' },
    },
    {
      label = 'PowerShell (Admin)',
      args = { 'powershell.exe', '-NoLogo', '-Command', 'Start-Process powershell.exe -Verb runAs' },
    },
    {
      label = 'PowerShell - Run in Workspace/Codes',
      args = { 'powershell.exe', '-NoLogo' },
      cwd = 'D:\\Workspace\\Codes',
    },
    {
      label = 'Git Bash',
      args = { 'D:\\Git\\bin\\bash.exe', '--cd-to-home' },
    },
    {
      label = 'Git Bash - Run in Workspace/Codes',
      args = { 'D:\\Git\\bin\\bash.exe' },
      cwd = 'D:\\Workspace\\Codes',
    },
    {
      label = 'PowerShell 7',
      args = { 'pwsh.exe', '-NoLogo' },
    },
    {
      label = 'PowerShell 7 (Admin)',
      args = { 'pwsh.exe', '-NoLogo', '-Command', 'Start-Process pwsh.exe -Verb RunAs -ArgumentList \"-NoLogo\"' },
    },
    {
      label = 'PowerShell 7 - Run in Workspace/Codes',
      args = { 'pwsh.exe', '-NoLogo' },
      cwd = 'D:\\Workspace\\Codes',
    },
    {
      label = 'CMD',
      args = { 'cmd.exe', '/K' },
    },
  },
}