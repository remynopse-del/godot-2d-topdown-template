# Greenfield — Milestone 2: Isometric conversion

A mobile-first pixel-art 2D adventure prototype built with Godot 4.7.x.

## Play
- **Perspective:** 3/4, 2:1 isometric diamond map.
- **Keyboard:** WASD or arrow keys move along the isometric grid.
- **Touch:** drag the virtual joystick in the lower-left corner.
- **Goal:** explore the clearing and walk around trees; solid trunk collision prevents walking through them.
- **Camera:** follows the player; world objects use Y-sorting for depth.

## Open on Android
1. Install the Godot Android editor from the official Godot download page.
2. Download this repository as a ZIP, or clone it with Git.
3. Open `mobile_prototype/project.godot` in Godot.
4. Let Godot import the project, then press Run.

## Browser and Android builds
GitHub Actions exports a browser build and an Android ARM64 debug APK. The first Pages deployment requires enabling **Settings > Pages > Build and deployment > Source: GitHub Actions**.

## Milestone 2 acceptance checks
- Isometric diamond terrain and path render.
- WASD/arrows and touchscreen joystick move along the isometric grid.
- Player and trees sort by vertical position.
- Tree trunks and diamond world boundary have solid collision.
- Browser and Android exports complete successfully.

## Scope
This is still a movement-and-exploration slice; combat, quests, inventory, NPCs and save data remain future milestones.
