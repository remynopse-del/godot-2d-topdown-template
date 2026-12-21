# Art and design resources discovered in Gmail

See [SOURCE_AUTHORITY_AND_VISUAL_DIRECTION.md](SOURCE_AUTHORITY_AND_VISUAL_DIRECTION.md) for source authority and gameplay-rule boundaries.

## Primary visual references

- Gmail image `PixelArtus_com.jpeg`: compact fantasy encounter composition, readable silhouettes, dark green ground palette, ground shadows and selective warm light.
- Gmail image `160c9bdacfa426bc341fc07a150480ac.jpg`: terrain silhouettes, small character scale, chunky props and strong shadows.
- Gmail image `1590f5940db44eb72258558de761fee6.jpg`: broader world and biome composition.
- These are visual references only; do not copy screenshot pixels into the game.

## Greenfield terrain implementation

- `scripts/terrain_map.gd` builds three independent Godot 4 TileMapLayer nodes: Ground, Paths and GroundDetails.
- The atlas is generated deterministically at runtime as a small pixel texture, so the prototype has no third-party tile-pack redistribution dependency.
- Tiles use a 64×32 diamond grid and nearest-neighbour filtering. The map remains 30×30 cells; the current milestone does not expand the playable area.
- Grass, shadowed grass, dirt path and mixed grass/stone tiles are separate atlas variants. The path is generated with a deterministic gentle bend and a short cross-path.
- Trees retain low trunk collision, separate ground shadows and a layered canopy so the player can sort around their bases.

## Player sprite

- `assets/player_spritesheet.png.b64` stores the generated 128×128 PNG as base64 text for the text-only repository workflow.
- It is a 4-column × 4-row atlas of 32×32 frames. Rows: down/front, left, right and up/back. Four frames per direction.
- Runtime decodes the PNG into an ImageTexture and uses nearest-neighbour filtering.
- The current character is still a prototype design; tune silhouette, animation timing, palette and foot placement through actual browser and Android playtests before locking the art.

## Asset-pack note

The Gmail attachment `GuttyKreum_JapaneseCity_Freev1.zip` is a 1920×768 preview plus 379 32×32 tiles. It is a Japanese-themed isometric city set, so it is not used in this forest clearing. Its creator permits use in media products but restricts redistribution of the pack/derivatives and extraction by end users. Keep its source archive and extracted originals out of this public repository. Listing/licence: https://guttykreum.itch.io/free-japanese-city-game-assets

## Art workflow research

- [Pixelorama](https://github.com/remynopse-del/Pixelorama) is the preferred dedicated pixel-art editor to investigate for tiles and animation.
- [Pixelorama-MCP](https://github.com/remynopse-del/Pixelorama-MCP) is an MIT-licensed AI-assisted drawing bridge, subject to a compatible running Pixelorama installation.
- The current game uses native Godot TileMapLayer and Sprite2D; no new external runtime addon is required.


## Current map refinement milestone

- The original hand-drawn `_draw()` terrain pass has been replaced by three runtime-generated `TileMapLayer` layers: ground, path and ground details.
- The 30×30 map footprint is unchanged. The main path now bends gently through the clearing, with a short cross-path and deterministic grass/stone accents.
- Trees now have three deterministic canopy size variants while retaining their trunk collision and low ground shadows.
- Godot 4.7's `TileSet.TILE_SHAPE_ISOMETRIC` and `TileSet.TILE_LAYOUT_DIAMOND_RIGHT` are used for the 2:1 tile grid.
- The generated in-chat forest screenshot is a visual direction board only; it is not included as a game asset. Avoid importing its UI or invented HP/MP values as gameplay.
