# Art and design resources discovered in Gmail

This file records the user's supplied visual and design references. The full source policy is in [SOURCE_AUTHORITY_AND_VISUAL_DIRECTION.md](SOURCE_AUTHORITY_AND_VISUAL_DIRECTION.md).

## Primary source use

- LAW (remynopse-del/-LAW-Dungeon) governs executable rules. Visual effects must not imply unverified ability effects or mechanics.
- The System (remynopse-del/PROJECT-SYSTEM) informs deterministic world simulation, NPC/world activity and source tracking; it remains a separate codebase.
- Gmail attachments and messages are the primary source pool for the user's chosen visual references, sprite direction, environment, map, lighting and world-building material.

## Pixel-art gameplay references

- Gmail image 160c9bdacfa426bc341fc07a150480ac.jpg: desert environment, small readable character scale, chunky terrain silhouettes, high-contrast props and shadows.
- Gmail image PixelArtus_com.jpeg: top-down fantasy encounter composition, readable character silhouettes, clustered figures, dark green ground palette, ground shadows and selective warm light.
- Gmail video videoplayback.mp4 (about 4 minutes): top-down action-combat reference with enemy telegraphs/health bars, loot drops and consumable pickups.
- Treat screenshots and video frames as visual/gameplay references only. Do not copy third-party screenshots or video frames into the game.

## Player character sprite — Greenfield prototype

- A generated original 4-direction pixel-art adventurer spritesheet is stored as base64 text at `assets/player_spritesheet.png.b64` so it remains portable through text-only repository tooling.
- The runtime decodes the PNG into an ImageTexture; no external image importer or binary asset upload is required.
- Atlas layout: 4 columns × 4 rows, 32×32 pixels per frame. Rows are down/front, left, right and up/back; each row contains four animation frames.
- The sheet is a prototype character design, not a final likeness or final art lock. Compare it against the Gmail references during playtests and refine silhouette, palette, scale and frame consistency before expanding the asset set.

## Japanese City Free Version — GuttyKreum

- Gmail attachment: GuttyKreum_JapaneseCity_Freev1.zip.
- Contains a 1920×768 tilemap preview and 379 individual static PNG tiles, each 32×32.
- The creator describes the pack as a Japanese-themed isometric city set.
- It may be useful for a later town/market test if it fits the confirmed setting and art direction.
- Keep the original ZIP and extracted source PNGs out of this public repository. The creator's itch.io licence permits use in monetized and non-monetized media products but prohibits redistribution of the asset pack or derivatives outside the media product and prohibits allowing users to extract them for reuse.
- Listing and licence: https://guttykreum.itch.io/free-japanese-city-game-assets

## LitRPG and world-building research

- Gmail attachment: Write a LitRPG: A Player-Friendly Guide to Creating Narrative Dungeon Crawls, Discovery Quests, Rescue Missions and More.
- Gmail attachment SOURCE.md: the existing He Who Fights with Monsters research ledger. It distinguishes book canon, official/secondary/community sources, inference and unconfirmed material; the corpus audit is incomplete.
- Use the guide for general craft principles such as consistent world consequences, meaningful choices, and progression with consequences. It does not override LAW.
- Use the book/source ledger for atmosphere and lore only where the project explicitly adopts those references. Keep book observations distinct from LAW-verified executable rules.

## Current prototype compatibility

The current Greenfield prototype is a compact 2:1 isometric clearing in Godot 4.7.2. Its map footprint remains deliberately small for browser and Android playtesting. Its procedural grass and trees use the Gmail reference images for palette, silhouettes, prop density and lighting rather than copying the images directly.
