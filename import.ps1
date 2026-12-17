# Copies the installed theme back into theme\ (after editing it in place), so git can record the change.
$ErrorActionPreference = 'Stop'
$installed = Join-Path $env:APPDATA 'Playnite\Themes\Fullscreen\DefaultScreenshots'
Copy-Item (Join-Path $installed '*') (Join-Path $PSScriptRoot 'theme') -Recurse -Force
Write-Host "Copied from $installed; run git status to see what changed."
