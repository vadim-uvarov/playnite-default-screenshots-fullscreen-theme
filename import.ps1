# Copies the theme's files back from the installed theme into theme\ (after editing them in place),
# so git can record the change. Only files that are already in theme\ are copied; add new ones by hand.
$ErrorActionPreference = 'Stop'
$installed = Join-Path $env:APPDATA 'Playnite\Themes\Fullscreen\DefaultScreenshots_3f6c2a7e-5b1d-4c8e-9a0f-7d2e4b6c8a1f'
$repoTheme = Join-Path $PSScriptRoot 'theme'

Get-ChildItem -LiteralPath $repoTheme -Recurse -File | ForEach-Object {
    $relative = $_.FullName.Substring($repoTheme.Length + 1)
    Copy-Item -LiteralPath (Join-Path $installed $relative) -Destination $_.FullName -Force
}

Write-Host "Copied from $installed; run git status to see what changed."
