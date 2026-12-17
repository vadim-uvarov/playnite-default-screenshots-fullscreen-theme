# Replaces the installed theme with theme\. Close Playnite first.
# The folder is emptied first: a leftover copy of a default-theme file would override Playnite's own.
$ErrorActionPreference = 'Stop'
$target = Join-Path $env:APPDATA 'Playnite\Themes\Fullscreen\DefaultScreenshots_3f6c2a7e-5b1d-4c8e-9a0f-7d2e4b6c8a1f'

if (Get-Process Playnite.FullscreenApp, Playnite.DesktopApp -ErrorAction SilentlyContinue) {
    throw 'Playnite is running. Close it, then run this again.'
}

if (Test-Path $target) {
    Get-ChildItem -LiteralPath $target -Force | Remove-Item -Recurse -Force
}

New-Item -ItemType Directory -Force $target | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'theme\*') $target -Recurse -Force
Write-Host "Installed to $target"
