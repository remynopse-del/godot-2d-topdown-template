# Greenfield — Forest Realm Map & Sprite Milestone

Status: map foundation implemented; source-sprite integration and full runtime/visual validation remain pending.
Target: Godot 4.7.2, 2D 2:1 diamond isometric, Android landscape, GL Compatibility.

## Scope

This milestone is only for map layout, terrain presentation, environment props and character/creature sprites. Do not add combat, essence, progression, quests or new System mechanics in this pass.

Keep the current 30×30 playable footprint and existing touch controls. Preserve the existing 64×32 diamond grid until a deliberate migration is tested. Do not convert to orthogonal 3/4 top-down coordinates.

## First realm visual identity

The tutorial begins in an original forest-and-lake realm. The player has just been transported there by the System. The landscape should feel welcoming but unfamiliar: lush forest, clear water, old stonework and subtle signs that the realm has a history.

Visual direction:
- High-quality hand-crafted pixel art with consistent 2:1 isometric perspective.
- Deep forest greens, moss, cool blue water, warm earth and restrained ancient-stone accents.
- Clear silhouettes and readable ground shadows; player and slimes must remain easy to identify at phone scale.
- Use selective highlights for water, runes and important landmarks, not excessive glow or UI noise.
- Pixel-perfect nearest-neighbour filtering; no blur or fractional scaling.
- Keep props and foliage grouped into believable clusters with open navigable space.

## Map composition: Verdant Foothills (working name)

The current footprint remains 30×30 cells. Compose the clearing as five readable sub-areas:

1. **Arrival meadow (centre):** open spawn space with a few small grass/flower details. Keep the player and first tutorial interaction unobstructed.
2. **Lake edge (west/north-west):** a curved shoreline, shallow water colour transition, reeds, rocks and a small waterfall feeding the lake. The water is a visual boundary; add collision before treating it as impassable gameplay terrain.
3. **Old waystone court (east/north-east):** broken low stonework, steps and a single focal waystone. This is a landmark, not an active gameplay mechanic until LAW authorizes one.
4. **Woodland rim (north, south and east edges):** mixed tree sizes, bushes, roots and occasional flowers. Use gaps to frame the clearing and avoid a solid wall of canopy.
5. **Slime approach (south-east):** a clear path from the meadow toward a small damp patch where tutorial slimes can be staged later. Do not place slimes in this map-only milestone unless their scene and behaviour are already part of the current branch.

Route design:
- One gently curving main path between the arrival meadow and waystone court.
- One short side path toward the lake overlook.
- A narrow woodland trail that reconnects to the main path.
- Avoid long straight corridors and avoid cluttering the central player movement area.

Landmark/readability checks:
- Waystone silhouette readable at 720p landscape and on a phone screen.
- Shoreline visually distinct from grass before collision is added.
- Tree collision is only around trunk/base; canopy must visually overlap the player using Y-sorting.
- Props that should be walked behind must use a foot/base sort anchor.
- Do not use large foreground decorations that hide the player or tutorial targets.

## Tile and layer plan

Retain separate layers and deterministic seeded placement:
1. Ground base: grass and low-contrast variation.
2. Water: lake and waterfall pool, animated only after the static shoreline reads clearly.
3. Paths: worn earth, scattered stones and broken flagstone.
4. Ground details: flowers, grass clumps, pebbles, reeds and leaf litter.
5. Props/structures: waystone, ruins, stairs, logs, signposts and boulders.
6. Occluding canopy: trees and tall vegetation sorted by ground anchor.

Use reusable atlas variants rather than painting every cell individually. Avoid large per-frame procedural pixel loops once the map is stable; prefer prebuilt textures/atlases and lightweight TileMapLayer placement for Android.

## Sprite production targets

### Player
- Keep the existing four-direction 4×4 sheet compatible with the current player script while the replacement is prepared.
- Direction rows: down/front, left, right, up/back.
- Four frames per row: idle/step cycle with a clear planted-foot silhouette.
- Consistent 32×32 frame size for the current prototype unless a measured replacement proves a different size is needed.
- Foot pivot at the bottom-centre; shadow separate from the body.
- Avoid changing the current sheet's frame order without updating and testing the animation script in the same commit.

### Slime tutorial enemy (art-only preparation)
- Distinct silhouette from grass and water; saturated but not neon green.
- Four-direction movement where practical, with a readable idle pulse, squash/stretch on movement and a short hit/recoil frame.
- Keep the slime's ground shadow separate from its body and its foot/base anchor at the bottom-centre.
- Do not add stats, damage, abilities or drops in this milestone.

### Environment sprites
- Tree: trunk/base collision, separate canopy visual, three scale variants with shared palette.
- Bush/flowers: low-profile, non-colliding decoration unless explicitly marked otherwise.
- Waystone/ruin: consistent stone palette and clear top/side shading.
- Water: tileable surface variants and restrained ripple animation; waterfall animation should be a separate small sprite strip, not a full-screen shader.

## Asset provenance and licence handling

- Existing player atlas is stored as `mobile_prototype/assets/player_spritesheet.png.b64`; preserve it until a validated replacement is ready.
- Existing map is generated by `mobile_prototype/scripts/terrain_map.gd`; inspect and extend rather than replacing it blindly.
- User-supplied Gmail art packs have been inspected and the user has explicitly authorized their use for this project. Check each asset's projection, frame bounds and pivot before importing; preserve source filenames and provenance. No licence/readme file was found in the inspected Small Forest archive.
- Generated concept images are visual direction only. They are not production tiles or character sprites and must not be sliced into game assets.
- Record the original filename, source message, creator and licence in the asset manifest for every imported pack.

## Acceptance gates

- 30×30 map bounds and 2:1 projection remain intact.
- Existing player movement, camera follow, Y-sorting, tree collision and virtual joystick are not regressed.
- Player remains visible against every ground palette.
- No water/shoreline cell is accidentally presented as traversable unless collision supports it.
- All sprites use consistent frame dimensions, pivot and scale.
- Atlas edges do not bleed; nearest-neighbour filtering is retained.
- Deterministic map seed produces the same placement on repeated runs.
- Godot 4.7.2 headless import, project smoke test and Web export passed on commit `299418f5a49d3de753b3bee4d3d6c102780818b5`.
- Android ARM64 APK export, signature verification and artifact upload passed on the same commit.
- GitHub Pages deployment failed after successful browser artifact upload; a public browser URL is not yet verified.
- Fresh browser and Android ARM64 CI exports pass for the exact commit.
- Actual phone playtest remains unverified until installed and confirmed on-device.

## Source authority

HWFWM book canon is the primary authority for lore-dependent world details. LAW/Scofox verified rules are the authority for executable gameplay mechanics. Community catalogues, inference and original art direction must remain labelled as such. This map's name, layout, visual motifs and realm setting are original game implementation, not book-canon claims.
