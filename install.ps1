# Replaces the installed theme with theme\. Close Playnite first.
# The folder is emptied first: a leftover copy of a default-theme file would override Playnite's own.
$ErrorActionPreference = 'Stop'
$target = Join-Path $env:APPDATA 'Playnite\Themes\Fullscreen\DefaultScreenshots'

if (Get-Process Playnite.FullscreenApp, Playnite.DesktopApp -ErrorAction SilentlyContinue) {
    throw 'Playnite is running. Close it, then run this again.'
}

if (Test-Path $target) {
    Get-ChildItem -LiteralPath $target -Force | Remove-Item -Recurse -Force
}

New-Item -ItemType Directory -Force $target | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'theme\*') $target -Recurse -Force
Write-Host "Installed to $target"
