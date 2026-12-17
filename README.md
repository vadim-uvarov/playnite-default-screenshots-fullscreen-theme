# Default + Screenshots (Playnite fullscreen theme)

Playnite's default fullscreen theme (Playnite 10.67) with a **Screenshots** strip on the game details page.
The screenshots come from the Screenshot Utilities add-on, which must be installed.

- Thumbnails sit between the buttons and the description. Moving onto them shows a large preview
  and darkens the rest of the page.
- If a game has screenshots from more than one source, chips above the strip choose the source.
- Pressing A on a thumbnail opens it full screen. That viewer is part of the
  Fullscreen Edit Metadata extension (1.2 or later), not of this theme.

## Files

- `theme/`: the complete theme, as installed.
- Changed from Playnite's default theme: only `theme.yaml` (id, name, author) and
  `Views/GameDetails.xaml` (the screenshot strip, preview and styles).

Installed location: `%APPDATA%\Playnite\Themes\Fullscreen\DefaultScreenshots`.
Fullscreen uses it because it's selected in fullscreen Settings (saved in `%APPDATA%\Playnite\fullscreenConfig.json`).

## Scripts

- `install.ps1`: copies `theme\` to the installed location. Close Playnite first.
- `import.ps1`: copies the installed theme back into `theme\`, for when it was edited in place.

Run them with `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`.

## License

MIT, see [LICENSE](LICENSE). Most of the theme is Playnite's default fullscreen theme
(MIT, Copyright (c) 2020 Josef Nemec); the screenshot strip is the addition here.
The audio files keep their own licenses, listed at the end of LICENSE.
