# build-jwasm.ps1 — 用 JWasm 编单个 .asm 为 DOS MZ EXE
param([Parameter(Mandatory=$true)][string]$AsmPath, [string]$OutExe = '')
$ErrorActionPreference = 'Stop'
$jwasm = (Get-Command jwasm.exe -ErrorAction SilentlyContinue).Source
if (-not $jwasm) { $jwasm = 'C:\mingw64\bin\jwasm.exe' }
if (-not (Test-Path $jwasm)) { throw '找不到 jwasm.exe' }
$AsmPath = (Resolve-Path $AsmPath).Path
if (-not $OutExe) {
    $dir = Split-Path $AsmPath -Parent
    $stem = [IO.Path]::GetFileNameWithoutExtension($AsmPath)
    $OutExe = Join-Path (Split-Path $dir -Parent) "build\$stem.EXE"
}
New-Item -ItemType Directory -Force (Split-Path $OutExe -Parent) | Out-Null
& $jwasm -mz "-Fo$OutExe" $AsmPath
if ($LASTEXITCODE -ne 0) { throw "JWasm 失败, 退出码 $LASTEXITCODE (注: JWasm 对 -mz 常返回 1 但文件已生成, 以 OutExe 是否存在为准)" }
Write-Host "完成: $OutExe"
