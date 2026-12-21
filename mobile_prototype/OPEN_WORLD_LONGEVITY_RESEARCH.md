# Open-world longevity research and Greenfield design plan

**Research date:** 2026-12-21  
**Project:** Greenfield — Godot 4.7.2, 2:1 isometric pixel art, Android-first  
**Status:** Design/research foundation. This document does not add progression formulas or executable gameplay rules.

## Executive finding

A long-lived open world is not made durable by size or by endlessly generating tasks. It lasts when players can set their own pace, notice meaningful possibilities, make choices that change the world, and return to places that have visibly developed. Content density, legibility, consequences and systemic variety matter more than raw map acreage.

For Greenfield, the target is a **small world with deep continuity**: begin with one compact, memorable region; make its ecology, landmarks, inhabitants and history legible; let player actions alter it; then expand only when the current region is stable and has a clear reason to grow.

## Research findings

### 1. Curiosity is a better exploration driver than map size

Bethesda's Todd Howard describes curiosity and rewarding exploration as central to open-world design. The useful lesson is not to scatter collectibles everywhere; it is to place readable clues, unusual silhouettes, partial views, environmental stories and landmarks that invite a player to ask "what is that?" and then reward the effort of finding out.

A peer-reviewed study of level-design patterns found that exploration patterns can increase curiosity-driven exploration, while the effect depends on context such as whether players have a goal and what reward they expect. This supports combining open-ended discovery with optional, understandable goals rather than relying on mystery alone.

**Greenfield adaptation**
- Build a small number of strong landmarks, each with a visual clue and a discoverable explanation.
- Use paths, sightlines, lighting, unusual vegetation, ruins and soundless visual changes to suggest nearby discoveries.
- Reward investigation with knowledge, safe routes, relationships, resources or world-state changes—not only loot.
- Do not place a marker on every discovery. Let observation and the map's revealed areas do some of the work.

### 2. Self-pacing and player-chosen goals are core to the open-world experience

A University of York thesis found self-pacing through choosing what to engage with to be a unifying part of open-world play. A related study of open-world player experience identified content density, connected/accessibly laid-out spaces, optional activities and the ability to engage or disengage at will as important elements.

**Greenfield adaptation**
- Maintain a clear main direction, but never require the player to follow it every session.
- Offer several different kinds of nearby activity: exploration, social discovery, environmental problem-solving, resource gathering, investigation and (later) combat.
- Allow the player to walk away from optional events without a punishment timer.
- Keep a calm, low-pressure baseline. No daily chores, streak penalties or constant quest pop-ups.

### 3. Persistent consequences make the world feel inhabited

Techland's open-world design discussion describes settlements that continue operating while the player is idle, characters following routines, and locations changing in response to player choices. Cleared or helped locations can become inhabited or change faction control, producing new services and future opportunities.

**Greenfield adaptation**
- Give important locations a small number of authored, visible world states.
- Let major actions change who is present, what is available, which paths are safe, and what people say.
- Use a persistent event history so a later scene can refer to an earlier action.
- Avoid simulating every object continuously. Update the coarse world state cheaply and resolve detailed behaviour near the player.

### 4. Replayability comes from meaningful decisions, not random variation alone

Game design discussions of replayable systems emphasise decisions with visible costs, benefits and consequences. Procedural generation can create variation, but random content without context becomes repetitive. The useful unit is a situation that asks the player to choose between competing priorities.

**Greenfield adaptation**
- Use authored encounter patterns with contextual variations.
- Ensure choices are informed: communicate likely costs, risks and benefits when the character could reasonably know them.
- Let choices have persistent consequences without making every decision irreversible.
- Prefer a few distinct event families with multiple causal variations over hundreds of unrelated random tables.
- Do not add a "choice" if one option is always obviously optimal.

### 5. Progression should widen play, not merely inflate numbers

The HWFWM source notes and general RPG design references repeatedly foreground discovery, changing capabilities, institutions, resource economies and social consequences. For Greenfield, the important adaptation is to make new knowledge or capabilities change which routes, people, threats or mysteries the player can meaningfully engage with.

**Greenfield adaptation**
- Do not invent rank thresholds, XP curves, ability costs, damage formulas or loot probabilities.
- Use LAW-verified progression rules only when they pass LAW's runtime gate.
- Treat unverified book observations as lore/research, not executable mechanics.
- When a verified progression milestone eventually arrives, it should open a new decision space, not just raise damage.

## Greenfield longevity model

Use five connected layers:

1. **Authored anchors** — memorable landmarks, settlements, ruins, routes and regional mysteries.
2. **World continuity** — time, weather/seasonal state where affordable, local resources, population pressure and persistent event history.
3. **Independent actors** — NPCs and factions with schedules, needs, goals, bounded memories and limited knowledge.
4. **Contextual events** — encounters selected from causal context, with cooldowns and valid quiet outcomes.
5. **Player authorship** — decisions that alter local safety, trust, access, trade, knowledge and future opportunities.

These layers should be data-driven and deterministic where they affect state. A language model may draft optional dialogue or descriptions from validated facts, but it must not choose authoritative state transitions or silently create mechanics.

## Simulation and mobile performance

Adapt PROJECT-SYSTEM's current architecture rather than importing its Python implementation into Godot:

- Use stable IDs, versioned rules, deterministic seeds and append-only world events.
- Keep far-away regions at coarse simulation resolution; promote only the active region and nearby actors to detailed simulation.
- Advance schedules and ecology in bounded ticks, not per-frame loops.
- Store only meaningful changes; do not create a save event for every decorative animation.
- Use event reasons and source context to explain why an encounter happened.
- Respect encounter cooldowns and allow silence when nothing meaningful is happening.
- Bound NPC memory and planning/action budgets.
- Make narrative text read-only with respect to game state.
- Keep a replayable event log so bugs and surprising outcomes can be reproduced.

The current PROJECT-SYSTEM repository describes deterministic simulation, seeded actions, versioned rules, hash-chained events, replay/save validation, a context-aware encounter director, simple habitat ecology and goal-based NPC behaviour. It also documents that these systems remain prototypes and have limitations. Greenfield should consume their design contracts only through a deliberate adapter; it should not copy the Python engine into the Godot runtime.

## Proposed implementation sequence

### Phase A — current focus: map and player
- Keep the compact map footprint.
- Improve terrain transitions, visual landmarks, tree/foliage readability, player silhouette and directional animation.
- Confirm movement, collision and touch control on the actual phone.
- Do not add large-scale simulation yet.

### Phase B — world identity and lore
- Add a data-driven lore codex with source provenance and spoiler/visibility metadata.
- Add a few environmental lore discoveries to the current region.
- Make lore discoverable through objects, signs, ruins and optional System speech bubbles.
- Keep lore records separate from executable rules.

### Phase C — persistence and local continuity
- Add versioned save data and a small event log.
- Persist discovered landmarks and player-caused local changes.
- Add one NPC with a schedule and bounded memory only after map/sprite approval.

### Phase D — local ecology and factions
- Add one habitat model and a small number of species/resource signals.
- Add one faction with a clear local agenda.
- Let events arise from causal conditions rather than a flat random encounter table.

### Phase E — progression and wider world
- Integrate only LAW-verified, runtime-approved mechanics.
- Add a second region only after the first has strong playtest evidence.
- Expand in layers: local map, connected subregion, regional map, then distant territories.

## Playtest measures

Do not optimise only for hours played. After each test, record:
- Did the player notice a landmark without a marker?
- Did they understand why an event occurred?
- Did they choose their own activity, or feel pushed by notifications?
- Did returning to a place reveal a meaningful change?
- Did exploration produce knowledge or options, not only items?
- Did any event feel repetitive, arbitrary or intrusive?
- Did the map remain readable on a phone screen?
- Did the game maintain stable frame pacing and acceptable memory use?

A good early target is a short session with at least one self-chosen discovery and one understandable consequence—not a large amount of content.

## Research and source references

- Todd Howard on curiosity-led open-world design, Game Developer (2016): https://www.gamedeveloper.com/design/in-open-world-game-design-curiosity-is-key-says-bethesda-s-todd-howard
- Techland, *A World Made for Exploration – Open World Design* (2024): https://techland.net/blog/a-world-made-for-exploration-open-world-design
- Hughes, *Understanding specific gaming experiences: the case of open world games* (University of York PhD thesis, 2023): https://etheses.whiterose.ac.uk/id/eprint/33608/
- Gómez-Maureira et al., *Level Design Patterns That Invoke Curiosity-Driven Exploration* (ACM PACM HCI, 2021): https://doi.org/10.1145/3474698
- *Replayable Games — Game Mechanics As Periodic Dilemma Generators*: https://www.gamedeveloper.com/design/replayable-games---game-mechanics-as-periodic-dilemma-generators-pdg-
- Game Studies, *Too Afraid to Go Deeper* (2024), open-world exploration and environmental learning: https://gamestudies.org/2404/articles/evans/index.html
- PROJECT-SYSTEM architecture and simulation references:
  - https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/SYSTEM_SIMULATION.md
  - https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/ENCOUNTER_GENERATION.md
  - https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/ECOLOGY_SIMULATION.md
  - https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/NPC_BEHAVIOUR.md
- Godot 4.7 TileSet/TileMap guidance: https://docs.godotengine.org/en/4.7/tutorials/2d/using_tilesets.html

## Explicit non-goals

- No endless procedural map expansion.
- No daily login rewards, chores or artificial scarcity timers.
- No constant encounter spam or compulsory notification stream.
- No autonomous LLM state mutation.
- No invented LAW progression or combat formulas.
- No large-world performance claims before Android profiling.
