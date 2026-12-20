# Game design pillars

These are original implementation notes distilled from the Gmail-supplied LitRPG design guide. They are general design guidance, not copied game rules.

## 1. One source of truth

Maintain a versioned System Bible for:
- Player attributes and derived values
- Short-term resources and regeneration
- Ability costs, cooldowns, ranges and status effects
- Enemy stats, telegraphs, resistances and drops
- Item rarity, stack rules, equipment and crafting
- Quest objectives, failure states and reward conditions
- Progression thresholds and unlock prerequisites

Changes to a rule must update the source of truth and its tests together.

## 2. Keep stats separate from resources

- Attributes describe a character's longer-term capabilities.
- Resources such as health, stamina and mana limit what the character can do in the current encounter.
- Recovery and cooldown rules should be explicit.
- A stat or resource should exist only if it changes a decision or outcome.

## 3. Make costs create choices

Combat should create understandable trade-offs: spend a limited resource now, preserve it for a more dangerous threat, use a consumable, retreat, or change tactics. Avoid decorative numbers that never affect play.

## 4. Make progression change possibilities

Progression should unlock new approaches, roles or risks—not only larger damage numbers. A successful milestone should create a new capability and a new design challenge.

## 5. Make loot and quests matter

Loot should support equipment decisions, crafting, trade or quest solutions. Quest chains should build on earlier information and consequences. Carry forward important injuries, resources, discoveries and world-state changes.

## 6. Give the world independent motives

NPCs, factions and enemies should have goals beyond waiting for the player. Their responses should be understandable from their needs, knowledge, relationships and available resources.

## 7. Let the interface respect pacing

Show important changes clearly, but do not interrupt play for every minor event. Reserve full character-sheet or progression summaries for meaningful milestones; use compact feedback for routine actions.

## 8. Make victories change the world

A major success can attract attention, alter local safety, change faction relationships, open new routes or create new responsibilities. The next challenge should respond to what the player has already done.

## 9. Test rules as features

Each new mechanic gets:
- A happy-path test
- A boundary/edge-case test
- A failure or recovery test
- A playable build that demonstrates the change
