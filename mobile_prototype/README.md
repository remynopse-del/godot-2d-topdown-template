# Greenfield — Small Isometric Playtest Map

A compact, mobile-first pixel-art exploration slice built with Godot 4.7.2.

## Play
- **Map:** a small 30 × 30 isometric tile clearing with grass, dirt paths and perimeter trees.
- **Player:** one visible pixel adventurer, spawned at the center.
- **Keyboard:** WASD or arrow keys move along the isometric grid.
- **Touch:** drag the virtual joystick in the lower-left corner.
- **Collision:** trees and the diamond-shaped map perimeter block movement.
- **Camera:** follows the player; trees and player use Y-sorting for depth.

## Run locally
1. Open `mobile_prototype/project.godot` in Godot 4.7.2.
2. Let the editor import the project.
3. Press Run.

## Browser and Android playtests
GitHub Actions exports a browser build and an Android ARM64 debug APK on pushes to this branch. Browser and APK artifacts are attached to the workflow run.

- **Browser playtest (GitHub Pages):** https://remynopse-del.github.io/godot-2d-topdown-template/
- **Actions build history:** https://github.com/remynopse-del/godot-2d-topdown-template/actions

The first GitHub Pages deployment requires **Settings → Pages → Build and deployment → Source: GitHub Actions**.

## Acceptance checks
- The compact isometric map fits the collision boundary.
- Player is visible at spawn and can move in four grid directions.
- Touch joystick and keyboard controls work.
- Player cannot pass through trees or leave the map.
- Browser and Android exports complete successfully.

## Scope
This is a controlled movement test map only. Combat, quests, inventory, NPCs, saves, and System/LAW gameplay are later milestones. Any future game rules will be separated into book canon, LAW rules, inference, and original implementation.
