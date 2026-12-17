# Copies theme\ into Playnite's fullscreen themes folder. Close Playnite first.
$ErrorActionPreference = 'Stop'
$target = Join-Path $env:APPDATA 'Playnite\Themes\Fullscreen\DefaultScreenshots'

if (Get-Process Playnite.FullscreenApp, Playnite.DesktopApp -ErrorAction SilentlyContinue) {
    throw 'Playnite is running. Close it, then run this again.'
}

New-Item -ItemType Directory -Force $target | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'theme\*') $target -Recurse -Force
Write-Host "Installed to $target"
