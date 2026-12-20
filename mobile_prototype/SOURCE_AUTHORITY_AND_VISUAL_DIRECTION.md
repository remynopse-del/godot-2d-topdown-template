# Source authority and visual direction

## Purpose

Greenfield is a small, phone-first 2D isometric playtest. This document defines how the user's LAW rules, System project and Gmail-supplied resources guide development. It does not import mechanics or assets without checking their source and status.

## Primary source order

1. **LAW rules and code** — `remynopse-del/-LAW-Dungeon`. This is the authoritative gameplay rules source. Read its rule records, schemas, registry, milestone notes and validation code before implementing progression, abilities, combat, items, rewards or encounter outcomes.
2. **The System** — `remynopse-del/PROJECT-SYSTEM`. Use its deterministic simulation, source-provenance, ecology, encounter-director and NPC-goal architecture as the preferred technical reference for world simulation. It is a separate project; do not merge its Python code into Godot or treat its prototype mechanics as LAW.
3. **Gmail resources** — the user's supplied source ledger, images, videos, asset packs and design references. Use these for lore research, visual direction, sprite references, environment design, map composition, lighting and world-building. Record the exact message/attachment and its limits before using it.

Stories and general LitRPG craft guides can inform atmosphere and presentation, but they do not override LAW rules.

## Rule safety and evidence

The LAW repository defines the following evidence classes: `book_canon`, `law_verified`, `inference`, `game_design` and `unverified`.

A gameplay rule may affect runtime only when LAW's gate permits it: evidence class `law_verified`, status `verified`, `executable=true` and `approved_for_runtime=true`. Book observations, inference, design ideas and unverified notes remain reference-only. Unknown rules fail closed.

Do not invent generic XP curves, rank thresholds, essence/ability costs, damage formulas, loot probabilities or progression effects. If LAW has not verified a mechanic, leave it out of runtime or mark it as a proposed game-design decision awaiting approval.

## System integration boundary

The System project's deterministic simulation and evidence-aware architecture can guide:
- Local world simulation and event history.
- NPC goals, schedules, needs and bounded memory.
- Habitat/ecology and encounter context.
- Deterministic outcomes, replay and save integrity.
- Source provenance and explicit uncertainty.

These are implementation patterns, not permission to create new LAW mechanics. World simulation must remain small and inexpensive during early phone playtests.

## Gmail visual direction

The supplied pixel-art reference depicts a compact top-down fantasy encounter with readable character silhouettes, a dark green ground palette, clustered props/enemies, visible ground shadows and selective warm light. Use those qualities as visual direction, not as source pixels to copy.

For the current compact clearing:
- Keep the existing 2:1 isometric grid and short readable paths.
- Use layered forest greens, restrained yellow-green highlights, dark canopy shadows and small ground details.
- Keep the player silhouette visually distinct from trees and ground clutter.
- Reserve bright effects and strong contrast for meaningful visual events; avoid constant screen noise.
- Add lighting as presentation first. A light spell, glow effect or other ability must not imply a gameplay effect unless LAW verifies it.
- Keep decorations non-colliding unless a deliberate, tested gameplay requirement says otherwise.

The Gmail LitRPG guide is general craft guidance: world rules should have consistent consequences, mechanics should create meaningful choices, and progression should change what the player can do. It is not a LAW rules source.

## Map and playtest policy

- Keep the current map footprint unchanged for the present playtest.
- Improve readability, sprite quality, collision clarity and atmosphere before adding territory.
- Expand the map only after browser and Android tests show the current area is stable and the next area has a clear gameplay purpose.
- Each significant code change must pass Godot import/smoke tests and produce browser and Android builds where CI supports them.
- Do not mark a build as phone-tested until the user confirms installation and play.

## Asset handling

Gmail screenshots and videos are references unless the user owns the source asset or its licence permits the intended use. Do not copy screenshot/video frames into the game. Keep asset-pack source archives out of the public repository when their licences prohibit redistribution or extraction. Record attribution and licence details for every imported asset.
