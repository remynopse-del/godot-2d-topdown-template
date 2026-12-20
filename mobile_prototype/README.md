# Greenfield — Milestone 1

A mobile-first, pixel-art, top-down prototype built with Godot 4.7.x.

## Play

- **Keyboard:** WASD or arrow keys.
- **Touch:** drag the virtual joystick in the lower-left corner.
- **Goal:** explore the grassy clearing and walk around trees; solid collision prevents walking through them.

## Open on Android

1. Install the Godot Android editor from the official Godot download page.
2. Download this repository as a ZIP, or clone it with Git.
3. Open `mobile_prototype/project.godot` in Godot.
4. Let Godot import the project, then press Run.
5. For an APK, open Project > Export, select Android, and export a debug APK. The CI workflow also creates an APK artifact.

## Browser and Android builds

The GitHub Actions workflow exports:
- Web build for GitHub Pages.
- Android ARM64 debug APK as a downloadable workflow artifact.

The first Pages deployment requires enabling **Settings > Pages > Build and deployment > Source: GitHub Actions** in this repository.

## Milestone 1 acceptance checks

- Project opens without script parse errors.
- Player moves in eight directions.
- Camera follows the player.
- Keyboard and virtual joystick both work.
- Trees and map boundaries have solid collision.
- Browser export and Android export complete successfully.

## Notes

This is a deliberately small, dependency-free first playable slice. It does not yet contain combat, quests, inventory, NPCs, or save data. Those will be added as separately testable milestones.
