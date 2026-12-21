# Greenfield Map Production Workflow

## Scope

This workflow is dedicated to the world map and environment art. It does not expand combat, quests, progression, or NPC simulation. The map should be authored as a readable, richly layered 3/4 top-down world, with a mobile-safe render budget and deterministic placement.

## Primary source pack

User-provided Gmail attachment: `Pixel Art Top Down - Basic v1.2.3.zip`.

Reviewed source contents:
- `TX Tileset Grass.png`: grass ground texture and paving/grass tile atlas.
- `TX Tileset Stone Ground.png`: stone ground pieces and transitions.
- `TX Tileset Wall.png`: wall and wall-face pieces.
- `TX Struct.png`: structural pieces.
- `TX Plant.png` and `TX Shadow Plant.png`: vegetation and matching shadows.
- `TX Props.png`: ruins, stone markers, signs, barrels, crates, benches, graves, well/fountain-like landmark, boulders and other set dressing.
- `TX Shadow.png`: prop shadow atlas.
- `TX Player.png`: included character sheet; retained as a reference until its frame layout is validated against the existing Greenfield player.
- `Texture/Extra/* with Shadow.png`: pre-composited plant and prop variants.

The pack's Scene Overview is the composition reference: connected outdoor stone routes, stepped masonry platforms, wall faces, stairs, gates, ruins, small landmarks, trees, scattered props and strong ground shadows. Greenfield will use an original forest-ruin layout rather than copy the sample scene pixel-for-pixel.

The asset pack is a Unity-oriented pack; Greenfield uses Godot. Import only the PNG texture assets required by the map. Do not import the Unity package or any Unity runtime code. Preserve pixel scale and nearest-neighbour filtering. The creator's itch.io licence permits free/commercial project use and modification, but explicitly prohibits redistribution or resale of the pack. Therefore, do not commit the source PNGs, Unity package, or extracted atlas files to this public repository. They may be used as integrated game content in the finished game. Keep source files in the user's local project or a private asset store/repository; the public CI pipeline needs a secure private asset-delivery step before it can export builds containing them. Creator listing: https://cainos.itch.io/pixel-art-top-down-basic.

## Important coordinate decision

The existing prototype terrain uses a 2:1 isometric TileSet. The new pack's overview and texture atlas are designed for a 3/4 top-down orthogonal grid with visible wall faces. Do not combine these coordinate systems. The map milestone should convert ground placement, movement transform, collision footprints, object anchors, sorting and camera framing together. Keep the existing player sprite until a replacement is proven to have matching directional frames.

## Map layers

1. Base ground: continuous grass using the pack's grass texture/palette.
2. Ground variation: mottled grass, worn earth, leaf litter, sparse stones and small tufts.
3. Routes: irregular flagstone paths with broken edges, junctions, side trails and partially buried sections.
4. Stonework: low walls, raised platforms, wall faces, steps and broken masonry.
5. Vegetation: large trees, medium trees, shrubs, flowers, grass clumps and shadow sprites.
6. Props: waystones, carved markers, crates, barrels, benches, pots, boulders and small environmental clues.
7. Foreground occluders: canopy/structure pieces sorted by foot/base anchor so the player can pass behind them.
8. Lighting and atmosphere: restrained warm pools near landmarks, cool canopy shade, subtle fog only if it remains performant and legible on Android.

## Composition targets

- A central clearing with the first waystone and an identifiable focal landmark.
- Multiple connected routes that branch and reconnect, rather than a single straight corridor.
- Distinct sub-areas: dense woodland edge, open meadow, broken stone approach, small ruin court, damp low ground and a quiet overlook.
- Sightline control: dense vegetation at the outer edge, openings that reveal landmarks, and occasional narrow passages.
- Landmark silhouettes visible at phone scale; avoid filling every tile with decoration.
- Props grouped into believable clusters with negative space around important discoveries.
- Deterministic seeded placement so a map rebuild does not shuffle the world unexpectedly.

## Repository and tool workflow

### User-owned repositories reviewed

- `godot-2d-topdown-template`: active Greenfield runtime and CI. All production changes land here.
- `Pixelorama`: dedicated pixel-art editor; use for atlas inspection, tile cleanup, palette matching and original Greenfield edits.
- `Pixelorama-MCP`: optional AI drawing bridge for Pixelorama; use only when a compatible Pixelorama process is available.
- `LibreSprite`: alternative pixel-art editor and animation tool.
- `LibreSprite-MCP`: optional prompt-assisted LibreSprite workflow; use only when the editor bridge is installed and reachable.
- `sprite-sheet-helper`: Blender sprite-sheet capture and metadata workflow; useful if future map props are rendered from 3D, not required for current 2D assets.
- `sprite-tools`: sheet linting, atlas packing, pivots, collision and normal-map utilities; use for validation of spritesheets and object atlases.
- `game-assets-maker`: video-to-transparent-animation pipeline; reserve for original animated foliage/water/creature frames, not static terrain.
- `video2spritesheet`: optional extraction path for user-owned video references; verify GPL-3.0 implications before adopting code.
- `AI-Sprite-Animation`: Unity-specific animation pipeline; research/reference only, not a Godot runtime dependency.
- `sprite-pose-agent`: browser-based pose planning and sheet export; useful for character animation, not terrain generation.
- `sprite-tools` and `sprite-sheet-helper` should produce exportable PNG/JSON artifacts; Greenfield owns final Godot import and validation.
- `TopdownStarter`: reference for top-down map composition, lighting/shadows, and tile-based scene structure. Do not wholesale copy its code/assets.
- `godot-top-down-controller`: reference for orthogonal movement, camera follow and collision feel. Adapt only the movement/camera concepts; retain Greenfield's touch controls.
- `PROJECT-SYSTEM`: separate architecture/research source for future deterministic world simulation. No Python simulation code is copied into the Godot runtime.
- `-LAW-Dungeon`: separate rules/game project. It does not define Greenfield's map art or mechanics.

Other user repositories were not added as runtime dependencies because they concern unrelated media, AI, computer vision, or general infrastructure. They remain available for future task-specific review; "use all repositories" means inspect and select relevant tools, not blindly merge every codebase.

## External GitHub research reviewed

- `leobaray/blobsmith-autotile-wirer` (MIT): candidate for future terrain TileSet wiring and 47-blob terrain validation. Its assets are optional; do not add the editor plugin until tested with the project's exact Godot version.
- `Myseri/TileGenerator`: procedural isometric terrain generator; useful as a research contrast, but its isometric output is not a match for the new orthogonal pack.
- `csbrandt/isometric-terrain`: road/river/forest/elevation architecture reference only; not a direct integration because of the coordinate mismatch.
- Godot Recipes' Godot 4 autotile guide: conceptual reference for terrain connectivity and edge/corner selection.

## Quality gates for every map pass

- Godot headless editor import succeeds with no script errors.
- Browser export and Android ARM64 APK export both complete.
- No missing texture regions, unintended filtering, texture bleeding or non-integer pixel scaling.
- Player collision and object collision use ground/foot anchors, not full canopy bounds.
- Y-sorting is based on the bottom/foot anchor for trees, props, walls and player.
- Map generation is seeded and repeatable.
- Phone-scale review checks route readability, landmark recognition, foliage density and touch-control visibility.
- Every significant map change gets fresh browser and Android playtest artifacts; never reuse an older build as the latest.

## Current status

Repository inventory and asset-pack review completed. The coordinate conversion and asset-atlas integration are the next implementation stage. The map is not yet converted or validated in-game.


## Integration status and constraints

- The user-supplied ZIP was recovered from the latest Gmail message and unpacked for inspection in the current working session.
- The pack contains all expected texture atlases and the sample scene overview. The source textures are available locally for analysis, but are not committed to the public GitHub repository because the creator's licence prohibits redistribution.
- The current project repository is public. Do not upload the pack's raw or extracted PNGs, Unity package, or standalone sprite sheets to it.
- To make reproducible public CI builds with these textures, use a private asset repository or another authenticated asset store and a repository secret/token in Actions. The source code can remain public while the asset store stays private.
- The user-owned `map-anything` repository is a computer-vision 3D reconstruction project, not a 2D tilemap dependency; do not add it to the runtime.
- `godot` is the engine source fork and not needed as a project submodule.
- `Pixel-Art-Renderer-Pro` has a conflicting README/licence declaration (MIT versus GPL-3.0); do not integrate until resolved.


## Verified source measurements and build checkpoint (2026-12-21)

The latest Gmail attachment was re-read and unpacked for direct inspection. Measured source dimensions:

- Scene Overview: 1200×1200 RGBA.
- Grass and stone-ground atlases: 256×256 RGBA each.
- Wall, plant, plant-shadow, props, prop-shadow and structure atlases: 512×512 RGBA each.
- Included player sheet: 128×128 RGBA.

Visual inspection confirms the source scene is an orthogonal 3/4 top-down ruin environment: irregular flagstone routes connect a central open court to raised wall terraces, stairs, gates, a circular upper landmark, a well-like feature, tree clusters, graves/markers and scattered storage props. Greenfield's layout should use this as a density and composition reference, not as a scene to copy. The existing 2:1 isometric prototype is still not converted; atlas dimensions alone are not enough to assume a tile cell size. The next implementation pass must inspect tile boundaries and pivot/anchor conventions before defining the Godot TileSet.

### CI verification checkpoint

Commit `9717e6931495321fbccf37f1efc13d32516787b4` completed GitHub Actions run `50704358737` successfully. Both jobs passed: Godot 4.7.2 headless import/smoke test and Web export; Android ARM64 APK export plus signature, zipalign and package metadata verification. Artifacts were created from that exact commit: browser artifact `17396699796` and Android artifact `17396974041`. These are valid playable builds of the current isometric prototype, not the forthcoming orthogonal asset integration.
