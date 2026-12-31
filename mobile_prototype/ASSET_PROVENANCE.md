# Greenfield visual asset provenance

This file records source packs inspected for the Godot isometric forest realm.

## Gmail source

Two recent messages with the exact subject `R` were inspected. The relevant source message is dated 26 December 2026.

### Isometric environment pack
- Attachment: `isometric tileset.zip`
- Contents: 115 separated PNG tiles, each 32×32 pixels, with isometric ground, vegetation, stones and water variants.
- Intended use: source material for the starting realm's terrain and environmental art.
- Status: inspected; not yet copied into the runtime project. The current map terrain is still generated procedurally in `scripts/terrain_map.gd`.

### Small forest pack
- Attachment: `Small Forest Asset Pack.zip`
- Contents: three tree families with four visual variants each, bushes, flowers, grass, ground tiles, fences, stones, sculptures, bench and chest.
- Intended use: forest props, vegetation and small environmental details.
- Status: inspected; not yet copied into the runtime project. Current trees and ground details are drawn by `scripts/obstacle.gd` and `scripts/forest_detail.gd`.

### Enemy animation pack
- Attachment: `Enemy_Animations_Set.zip`
- Contents: skeleton and vampire idle, movement, attack, damage and death strips.
- Intended use: later creature-art evaluation only. These are not slimes and must not be presented as the tutorial slime.
- Status: inspected; not used in this map/sprite milestone.

## Provenance and handling

- Source: user-supplied Gmail attachment, message subject `R`, 26 December 2026.
- Preserve original archive filenames and this provenance record when importing derived art.
- Do not claim that an asset pack contains a licence file: none was found in the inspected Small Forest archive.
- Do not replace the custom slime/player art with skeleton or vampire art.
- The starting realm's layout and name remain original game implementation, not HWFWM book-canon map claims.
