# GitHub Research and Integration Plan

Research date: 2026-12-21  
Target: Greenfield, Godot 4.7.2, GDScript, 2:1 isometric pixel-art, Android-first with browser playtests.

This is a review of the user's accessible GitHub repositories plus targeted GitHub-wide searches. It is not an exhaustive audit of every public GitHub repository. External projects are references or optional dependencies; nothing below is copied into the runtime without a separate compatibility and licence review.

## Current project baseline

- The current prototype is a small 2:1 isometric clearing with a controllable placeholder adventurer, tree collisions, a diamond world boundary, camera follow, Y-sorting and a custom touch joystick.
- Godot 4.7.2 Standard and the GL Compatibility renderer are used.
- The existing joystick already handles touch and mouse drag. Replacing it now would add risk without a demonstrated gap.
- The current milestone is a movement/exploration test, not a combat or RPG feature milestone.

## Relevant repositories owned or forked by the user

| Repository | Finding | Decision |
|---|---|---|
| `godot-enemy-ai` (fork of CodingQuests) | Godot 4.7 GDScript combat demo with a shared enemy state machine, telegraphed attacks, four enemy behaviours and health/hitbox components. MIT licence. README reports Windows testing; Android performance is not established. | Keep for a later combat milestone. Adapt the state-machine ideas and test on Android before adopting code. |
| `godot-top-down-controller` (fork of CodingQuests) | 8-direction controller, dash/i-frames and camera effects. MIT licence. Its demo is keyboard/mouse-oriented and aims with the mouse. | Reuse selected movement/camera ideas only; do not replace the current touch-first isometric controller. |
| `Pixelorama` | Open-source pixel-art editor with animation timelines, tilemap support and spritesheet export. | Use as an authoring tool, not a game runtime dependency. |
| `Pixelorama-MCP` | MIT-licensed MCP bridge for AI-assisted pixel drawing, layers, cel animation and Godot 4 SpriteFrames/TileSet export. | Strong optional art-production workflow when a Pixelorama desktop session is available. Inspect generated assets before committing. |
| `sprite-tools` | Browser/CLI/MCP sprite workflow for sheet linting, trimming, pivots, collision metadata, animation tags, atlas packing and Godot export. README advertises MIT + AGPL; the inspected LICENSE file is MIT, so confirm the exact code/package licensing before copying or redistributing components. | Use its hosted tools or evaluate its metadata checks for asset QA. Do not add it as a runtime dependency. |
| `sprite-pose-agent` | Browser-based pose planning and sprite-sheet workflow; supports frame alignment and pixel finishing. No LICENSE file was found at the repository root. | Do not copy or redistribute its code/assets unless a clear licence is supplied. It may be evaluated as a separate tool. |
| `game-assets-maker` | Video-to-transparent-frame workflow, with optional AI generation and Godot export skills. README says desktop support is Windows/macOS, not Android/Linux. MIT licence. | Optional desktop asset pipeline; not a requirement for this Android-first project. |
| `PROJECT-SYSTEM` | Separate evidence-aware research and deterministic RPG simulation project. | Keep separate. Its simulation concepts may inform future design, but do not merge its Python code into this Godot prototype. |
| `-LAW-Dungeon` | Separate LAW-authoritative Android-first dungeon project with its own evidence and validation rules. | Keep separate; do not import its mechanics into Greenfield by assumption. |
| `Games-` and `phaser` | Separate browser/Canvas and Phaser work. | Keep browser prototypes separate from this Godot source project. |

## GitHub-wide candidates reviewed

| Repository | Licence / compatibility finding | Decision |
|---|---|---|
| [Godot demo projects](https://github.com/godotengine/godot-demo-projects) | MIT. The 4.7 release includes a 2D isometric demo. | Primary reference for engine-native isometric patterns; adapt ideas, not sample art without attribution. |
| [Virtual-Joystick-Godot](https://github.com/MarcoFazioRandom/Virtual-Joystick-Godot) | MIT; README advertises Godot 4.2+ and fixed/dynamic/following modes. | Keep as a fallback if the custom joystick needs multi-mode behaviour. Current implementation is sufficient for milestone 1. |
| [Beehave](https://github.com/bitbrain/beehave) | MIT; behaviour-tree addon for Godot 4.x with runtime debugging and automated tests. | Candidate for later NPC/monster decision trees, after the world simulation requirements are defined. |
| [multi-layer-navigation-example](https://github.com/ewylson/multi-layer-navigation-example) | Unlicense; Godot 4.3 NavigationServer2D example. | Reference for future ground/flying navigation layers; validate against Godot 4.7.2 before use. |
| [godot-roguelike-example](https://github.com/statico/godot-roguelike-example) | MIT code; its Dawnlike tileset has a separate licence. | Useful architecture reference for data-driven items, factions, vision and procedural dungeons. Do not reuse its art without checking the asset licence. |
| [Iso & Orbit](https://github.com/Maxwell-M1/iso_and_orbit_godot) | Godot 4.7.2 GDScript demo, but uses a 3D perspective camera and click-to-move. | Not a direct fit for this 2D pixel-art project. |

## Integration order

1. Finish and test the current movement prototype on browser and Android.
2. Add real player idle/walk animation and a small set of original, licence-cleared environment assets.
3. Add interaction prompts and one simple object interaction.
4. Add data-driven NPCs with schedules/needs before combat.
5. Add combat only after the player controls, hit feedback and enemy telegraphs are validated on the phone.
6. Add navigation/behaviour-tree dependencies only when the corresponding gameplay needs them.

## Safety, licensing and build rules

- Keep each source repository and licence attribution visible in a third-party notices file before copying code or assets.
- Do not treat a fork as proof that all included assets are licensed for redistribution.
- Do not include raw asset packs that prohibit redistribution or extraction.
- Keep the Android and browser exports in CI. A code change is not considered delivered until the relevant build succeeds.
- APK signature verification in CI is not the same as confirming installation on the user's phone.
- The user's `agent-workforce` README currently says worker execution is disabled and all tasks require approval. Treat it as a task-control prototype, not an active 100-agent coding team.


## Open-world longevity and lore research (2026-12-21)

New project documents:
- [Open-world longevity research and Greenfield design plan](OPEN_WORLD_LONGEVITY_RESEARCH.md)
- [World lore bible and source integration](WORLD_LORE_BIBLE.md)
- [Original Greenfield world codex data](data/lore/world_codex.json)

The design research now incorporates peer-reviewed open-world exploration research, University of York work on self-pacing and player goals, developer interviews on curiosity and persistent world consequences, and replayability design analysis. The chosen direction is content density over map acreage, player-led pacing, curiosity-led landmarks, persistent consequences, contextual encounters, and small-region depth before expansion.

The PROJECT-SYSTEM source inventory has advanced beyond the older Gmail SOURCE.md: Book 1 has notes for all 113 numbered chapters (reconciliation remains); Book 2 has sequential review notes for 76 chapters (reconciliation remains); Book 3 has first-pass notes for 69 chapters and eight epilogues (reconciliation remains). The old ledger must be reconciled against newer progress records before declaring any volume complete. Later Gmail inventory notes also report Books 5, 7, 8 and 9 in a separate attachment batch; verify those exact source files and ledgers before using them.

The first original Greenfield lore seed is stored as draft codex data. It adapts broad ideas—an observing interface, magical ecology, resource traces, old routes, institutions and layered discoveries—into original names and concise original descriptions. These entries are not HWFWM canon and do not execute mechanics. Exact HWFWM facts remain in the separate source research, while LAW remains the only authority for executable gameplay rules.

The current milestone remains map/player visual quality. The codex file is a content foundation; a player-facing journal/codex interface and environmental clue placements are deferred until the map and sprite are approved.
