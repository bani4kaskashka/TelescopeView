# Puts the last release build (cargo build --release) where this user's files open with it:
#   %LOCALAPPDATA%\Programs\TelescopeView
# The build folder can sit on a hard drive that has to spin up first; this one is on the system
# drive, and it isn't touched by the next build until this is run again.
$ErrorActionPreference = "Stop"
$from = Join-Path (Split-Path $PSScriptRoot) "target\release\TelescopeView.exe"
$dir = Join-Path $env:LOCALAPPDATA "Programs\TelescopeView"
$exe = Join-Path $dir "TelescopeView.exe"
New-Item -ItemType Directory -Force $dir | Out-Null
# Copied first, so a failed copy leaves the old one in place.
Copy-Item $from "$exe.new" -Force
Get-ChildItem $dir -Filter "*.old" | Remove-Item -Force -ErrorAction SilentlyContinue
# A window that's still open keeps running from the renamed file.
if (Test-Path $exe) { Move-Item $exe "$exe.$(Get-Date -Format yyyyMMddHHmmss).old" }
Move-Item "$exe.new" $exe
Start-Process $exe "--register" -Wait
$opens = (Get-ItemProperty "HKCU:\Software\Classes\TelescopeView.Image\shell\open\command").'(default)'
Write-Output "Pictures open with: $opens"
Write-Output "Same as the build: $((Get-FileHash $exe).Hash -eq (Get-FileHash $from).Hash)"
