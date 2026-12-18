# run-dosbox.ps1 — 启动 DOSBox 并挂载 日常作业 与 tools\dos (无参数=停在根目录)
param([string]$Hw = '')
$ErrorActionPreference = 'Stop'
$base = Split-Path -Parent $PSScriptRoot
$dosbox = @('C:\Program Files (x86)\DOSBox-0.74-3\dosbox.exe','C:\Program Files\DOSBox-0.74-3\dosbox.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $dosbox) { throw '找不到 dosbox.exe, 先运行 scripts\check-env.ps1' }
$dosdir = Join-Path $base 'tools\dos'
$argsList = @('-c', "mount C `"$base`"", '-c', "mount D `"$dosdir`"", '-c', 'set PATH=D:\;%PATH%', '-c', 'D:')
if ($Hw) { $argsList += @('-c', "C:\$Hw") } else { $argsList += @('-c', 'C:\') }
Start-Process -FilePath $dosbox -ArgumentList $argsList
Write-Host "DOSBox 已启动 (C:=$base ; D:=$dosdir)"
