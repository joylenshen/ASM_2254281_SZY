# check-env.ps1 — 检查汇编作业所需的本机工具是否齐全
$ErrorActionPreference = 'SilentlyContinue'
$base = Split-Path -Parent $PSScriptRoot
function Mark($ok) { if ($ok) { '[OK] ' } else { '[缺] ' } }
Write-Host "== DOSBox =="
$dosbox = @('C:\Program Files (x86)\DOSBox-0.74-3\dosbox.exe','C:\Program Files\DOSBox-0.74-3\dosbox.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1
if ($dosbox) { Write-Host "$(Mark $true)$dosbox" } else { Write-Host "$(Mark $false)未找到 DOSBox —— winget install -e --id DOSBox.DOSBox --version 0.74-3" }
Write-Host ""
Write-Host "== DOS 工具链 (方案 A: tools\dos) =="
$dosdir = Join-Path $base 'tools\dos'
foreach ($f in 'MASM.EXE','LINK.EXE','DEBUG.EXE') {
    $p = Join-Path $dosdir $f
    if (Test-Path $p) { Write-Host "$(Mark $true)$p" } else { Write-Host "$(Mark $false)$p —— 从课程工具包拷入" }
}
Write-Host ""
Write-Host "== JWasm =="
$jwasm = Get-Command jwasm.exe -ErrorAction SilentlyContinue
if ($jwasm) { Write-Host "$(Mark $true)$($jwasm.Source)" } else { Write-Host "$(Mark $false)PATH 中无 jwasm" }
Write-Host ""
Write-Host "== Visual Studio =="
$vswhere = 'C:\Program Files (x86)\Microsoft Visual Studio\Installer\vswhere.exe'
if (Test-Path $vswhere) {
    $inst = & $vswhere -latest -property installationPath
    Write-Host "$(Mark $true)VS: $inst"
    $cl = Get-ChildItem "$inst\VC\Tools\MSVC\*\bin\Hostx64\x64\cl.exe" | Select-Object -First 1
    if ($cl) { Write-Host "$(Mark $true)cl.exe: $($cl.FullName)" }
}
Write-Host ""
Write-Host "提示: 本次作业的 EXE 是用 JWasm 编的; MASM/LINK 到位后用 run-dosbox.ps1 进 DOSBox 重新编一遍即可。"
