# Greenfield — world lore bible and source integration

**Status:** Initial world-lore foundation; original Greenfield adaptation is provisional.  
**Research source:** User-provided *He Who Fights with Monsters* materials and the separate PROJECT-SYSTEM chapter research.  
**Authority:** LAW remains the authority for executable gameplay rules.  
**Spoilers:** The source research may contain series-wide spoilers; in-game discovery order must be controlled separately.

## 1. What belongs in Greenfield

Greenfield should have a coherent world with a visible supernatural order, an independent history, magical ecology, settlements, institutions, competing interests and a System that observes the player's journey. Lore should be encountered through exploration and consequence—not delivered as a large exposition dump.

The System's presentation remains as previously specified for this project: no physical body and no voice; it communicates through restrained speech bubbles, and the player responds by typing. It may show curiosity or attention toward the player, but it should not chatter constantly or interrupt ordinary play.

## 2. Source authority and evidence classes

Keep these categories separate in every lore record:

| Class | Meaning | Runtime use |
|---|---|---|
| `law_verified` | A rule explicitly verified in the user's LAW source, with locator and approval | May affect gameplay only when status is `verified`, `executable=true`, and `approved_for_runtime=true` |
| `book_canon` | A fact explicitly stated or directly shown in an authorised HWFWM book source | Lore/reference only; not automatically a Greenfield rule |
| `inference` | Interpretation or synthesis across passages | Reference only until reviewed as original game design |
| `game_design` | Original Greenfield worldbuilding or design decision | Can be used as lore after approval; mechanics still require versioned rules and tests |
| `unverified` | Missing, ambiguous, conflicting or not yet reviewed | Hidden from authoritative codex presentation; never executable |

A canon observation can inspire an original Greenfield idea, but the adaptation must be recorded as a separate `game_design` entry. Never silently relabel a book observation as LAW.

## 3. What the current source research actually covers

The older Gmail `SOURCE.md` is a working ledger and is now out of date relative to newer PROJECT-SYSTEM records. Reconcile it with the current research repository before declaring source availability or chapter coverage complete.

Current inspected PROJECT-SYSTEM progress records report:

- **Book 1:** notes exist for all 113 numbered chapters. The chapter-note pass is complete, but cross-chapter reconciliation, locator verification and interlude/appendix checks remain.
- **Book 2:** sequential chapter review notes are present for its 76 chapters. The book-level reconciliation and completeness checks remain.
- **Book 3:** first-pass notes cover 69 numbered chapters and eight epilogues. Cross-chapter mechanics and contradiction reconciliation remain.
- **Books 4 and 6:** older Gmail ledger reports extracted text, but newer chapter-level coverage must be inspected before making a completion claim.
- **Books 5, 7, 8 and 9:** the newer Book 1 progress record says a Gmail search surfaced a separate attachment batch containing these volumes. Confirm exact files and progress records before treating them as available or reviewed.
- **Books 10–12:** the newer Book 1 progress record reports an inventory gap from its targeted Gmail search. This is not proof that the books do not exist.

The series research must continue sequentially, with chapter locators and contradictions retained. Do not mark a volume complete merely because a chapter-note file exists.

## 4. HWFWM elements worth adapting as design patterns

These are source-backed inspirations, not a claim that Greenfield shares the HWFWM setting or its exact rules.

### A. A System that makes the world legible
The Book 1 notes describe an interface that can surface identity, status, quests, inventory, map information and help. Greenfield can adapt the *function* of a readable world interface: discovered knowledge, important changes, known threats, and contextual prompts. The Greenfield System's speech-bubble interface is original presentation.

### B. Magical ecology has geography
Book 3 research notes distinguish the amount of ambient magic from its intensity/quality, and describe consequences for manifestations, threat levels and ritual feasibility. Greenfield can adapt the broader idea that magical conditions vary by place and affect local ecology. Its own terms, thresholds and effects must be original and classified as game design until approved by LAW.

### C. Magic has material and social consequences
Book 1 observations include magical materials, consumables, monster-derived resources and a magic-based currency. Book 3 notes describe resource markets and institutions responding to shifts in supply. Greenfield should make supernatural resources part of trade, craft, local politics and environmental change rather than isolated loot tables.

### D. Progression is embedded in society
The source notes describe institutions, training, rank assessment, markets, social status and organisations around supernatural capability. Greenfield can adapt the design principle that power changes a character's opportunities and social relationships. Do not import rank names, thresholds, costs or effects as mechanics without LAW verification.

### E. Quests can emerge from discovered situations
Book 1 notes describe an exploration objective leading to a hidden underground discovery, with optional objectives and conditional rewards. Greenfield can adapt layered discoveries: a visible landmark leads to an investigation; the investigation reveals a deeper problem; optional risks reveal extra knowledge. Rewards and mechanics remain subject to LAW.

### F. The world contains people with independent motives
HWFWM's broader setting mixes adventurers, institutions, factions, markets, politics, ordinary life and supernatural threats. Greenfield should not reduce every inhabitant to a quest marker. PROJECT-SYSTEM's goal-driven NPC design is the technical reference for schedules, needs, faction orders, local knowledge and bounded memory.

## 5. Original Greenfield setting seed (provisional game design)

The following is new Greenfield material, not HWFWM canon and not LAW-verified mechanics. It is intentionally small enough to introduce through the current clearing and expand only after playtests.

### The Verdant Reach
A forested frontier around a network of old stone waypoints. The clearing currently used for the prototype sits near one of these waypoints. Paths are older than the visible settlements; some are maintained, some have been reclaimed by vegetation, and some lead to places that local maps no longer agree about.

### The Quiet Ledger
The world's System is known in fragments as the Quiet Ledger. It has no body or voice. It appears in restrained text bubbles when a discovery, danger, promise or consequential change warrants attention. It records what the player has actually observed, distinguishes rumour from confirmed fact, and does not claim omniscience. Its interest in the player should emerge gradually through unusual but explainable observations—not constant commentary.

### The Veilfall
A historical event remembered differently by different communities. Some accounts describe a change in the world's magical climate; others describe roads, ruins and boundaries becoming difficult to map. The cause is disputed. The player should discover conflicting records rather than receive one authoritative exposition. This is a mystery hook, not a confirmed cosmological explanation.

### Resonance fields
Places differ in the availability and intensity of ambient magic. The local field affects which phenomena are plausible in the region, but exact numerical thresholds and gameplay effects are not defined here. Greenfield may represent these conditions through flora, light, weather-like visual cues and local stories before any simulation is added.

### Heartshards
Some supernatural creatures leave behind a durable residue that can be studied, traded or used by skilled practitioners. Not every creature leaves one, and the reasons are not yet known. This is a proposed lore concept only; it must not become a drop rule or crafting recipe until designed and approved.

### Waystones
Old stone structures mark routes and may preserve fragments of maps, names or events. Their original builders and purpose are unknown. A waystone is a good early exploration landmark and a natural place for the Quiet Ledger to surface a short, contextual message.

### The Wayfarers' Compact
A loose network of guides, surveyors, local wardens and independent adventurers. It is not a universal authority. Its members disagree about how to protect settlements, record dangerous places and manage supernatural resources. This provides a future social/faction layer without forcing the player into a single allegiance.

### The first regional mystery
The current clearing is quiet, but the waystone's markings do not match the route shown on the oldest local map. Nearby plants show unusual growth around certain stones. No monster attack or quest needs to happen immediately; the first reward can simply be a newly understood place and a question worth following.

## 6. Lore delivery rules

- Use short, authored discoveries with a source/knowledge state.
- Deliver information through environmental details, signs, journals, maps, object descriptions, NPC remarks and occasional Quiet Ledger speech bubbles.
- A character can be wrong. A rumour remains a rumour until corroborated.
- The player should be able to ignore optional lore and return later.
- Do not reveal a later-series spoiler in an early-region codex entry by default.
- Track whether the player has heard, read, inferred or verified a fact.
- Let discoveries change the map, available dialogue or future opportunities only through explicit, tested state transitions.
- Do not let lore text itself execute mechanics.

## 7. Data contract for in-game codex entries

The accompanying `data/lore/world_codex.json` uses these fields:

- `id`: stable unique identifier.
- `title`, `category`, `summary`: concise original in-game copy.
- `evidence_class`: `game_design`, `book_canon`, `law_verified`, `inference` or `unverified`.
- `source_refs`: chapter/section references for inspiration and audit.
- `spoiler_level`: controls when the entry may be revealed.
- `discovery_method`: how the player can learn it.
- `gameplay_effects`: empty unless a separate approved rule defines a state change.
- `status`: draft, reviewed or approved.

Only reviewed Greenfield `game_design` lore should be presented as the game's own world history. Source canon notes stay in research records, not in player-facing text.

## 8. Rights and release boundary

The HWFWM novels and their distinctive setting, characters, terminology and prose are third-party intellectual property. The project may keep concise, attributed research notes and use them as private design references. For a public or commercial Greenfield release, use original names, characters, places, prose and mechanics; do not reproduce novel text or present the game as an official adaptation. Obtain permission before distributing a direct fan adaptation. This document therefore keeps source analysis separate from the original Greenfield setting seed.

## 9. Research references

- PROJECT-SYSTEM source and chapter coverage: https://github.com/remynopse-del/PROJECT-SYSTEM/tree/main/docs/research
- PROJECT-SYSTEM lore ingestion policy: https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/LITRPG_CANON_INGESTION.md
- PROJECT-SYSTEM evidence policy: https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/EVIDENCE_POLICY.md
- PROJECT-SYSTEM NPC behaviour: https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/NPC_BEHAVIOUR.md
- LAW authority bridge: https://github.com/remynopse-del/PROJECT-SYSTEM/blob/main/docs/LAW_INTEGRATION.md
- LAW Dungeon: https://github.com/remynopse-del/-LAW-Dungeon
- Official publisher description of HWFWM Book 1: https://www.simonandschuster.com/books/He-Who-Fights-With-Monsters-Book-1/Travis-Deverell/He-Who-Fights-With-Monsters/9781638494010

## 10. Immediate next steps

1. Reconcile the older Gmail SOURCE.md against current PROJECT-SYSTEM book inventories and progress files.
2. Extract only concise, provenance-linked lore facts from the chapter notes; separate explicit canon from inference and one-off observations.
3. Review the Greenfield setting seed and turn approved entries into short in-game discoveries.
4. Keep the current map/player milestone in front: place only one or two environmental lore clues in the compact clearing after the art and movement pass is stable.
5. Implement the codex interface later as an optional journal/map layer, not as a new notification stream.
6. Add tests that prevent lore records with `book_canon`, `inference` or `unverified` labels from being interpreted as executable LAW rules.
