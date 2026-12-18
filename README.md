# Default + Screenshots (Playnite fullscreen theme)

Playnite's default fullscreen theme (Playnite 10.67) with a **Screenshots** strip on the game details page.
The screenshots come from the Screenshot Utilities add-on, which must be installed.

- Thumbnails sit between the buttons and the description. Moving onto them shows a large preview
  and darkens the rest of the page.
- If a game has screenshots from more than one source, chips above the strip choose the source.
- Pressing A on a thumbnail opens it full screen. That viewer is part of the
  [Fullscreen Edit Metadata](https://github.com/vadim-uvarov/playnite-fullscreen-edit-metadata-plugin)
  extension (1.2 or later), not of this theme.
- Favorite games show a small star in the top right corner of their card.

## Install

1. Install the Screenshot Utilities add-on (Playnite: Add-ons → Browse) and its screenshot providers.
2. Download the `.pthm` file from the [latest release](../../releases/latest).
3. Open it with Playnite: double-click it, or, if Windows doesn't know the file type, run
   `"%LOCALAPPDATA%\Playnite\Playnite.FullscreenApp.exe" --installext "<path to the .pthm>"`.
4. Confirm the install prompt and let Playnite restart.
5. In fullscreen, open Settings and select **Default + Screenshots** as the theme.

Built for Playnite 10.67 (fullscreen theme API 2.10).

## Files

The theme ships only the files it changes, as Playnite's theme guide recommends:

- `theme/theme.yaml`: id, name, author.
- `theme/Views/GameDetails.xaml`: the game details view with the screenshot strip, preview and styles.
- `theme/DerivedStyles/ListGameItemTemplate.xaml`: the game card in the main list, with a star on favorites.

Everything else (other views, styles, images, sounds, background music) comes from Playnite's own
default fullscreen theme at run time: Playnite uses a theme's file when it has one and the default
theme's file otherwise. So the theme also picks up later changes to the default theme's other files.

Installed location: `%APPDATA%\Playnite\Themes\Fullscreen\DefaultScreenshots_3f6c2a7e-5b1d-4c8e-9a0f-7d2e4b6c8a1f`.
Fullscreen uses it because it's selected in fullscreen Settings (saved in `%APPDATA%\Playnite\fullscreenConfig.json`).

## Scripts

- `install.ps1`: replaces the installed theme with `theme\`. Close Playnite first.
- `import.ps1`: copies the theme's files back from the installed theme into `theme\`,
  for when they were edited in place.

Run them with `powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1`.

## License

MIT, see [LICENSE](LICENSE). `Views/GameDetails.xaml` is based on Playnite's default fullscreen theme
(MIT, Copyright (c) 2020 Josef Nemec); the screenshot strip is the addition here.
