# FishPack — Fishing Level Datapack

A Minecraft Java Edition datapack that adds a fishing XP system and an automated Fisherman villager.

---

## Installation

1. Copy the `fishpack` folder into your world's `datapacks/` directory.
2. Run `/reload` in-game (or start the server).
3. A confirmation message appears in chat when the pack is active.

**Pack format:** `71` (adjust in `pack.mcmeta` if your version requires a different number).

---

## Fishing Level System

Every fish caught gives you XP and shows a message in chat:

```
[FishPack] Fish caught! +27 XP  |  Level 12  (340/650 XP)
```

### XP per catch

```
XP gained = 15 + current fishing level
```

| Fishing Level | XP per catch |
|---|---|
| 0 | 15 |
| 10 | 25 |
| 25 | 40 |
| 50 | 65 |
| 75 | 90 |
| 99 | 114 |

### XP to level up

```
XP needed for level N -> N+1  =  (N + 1) * 50
```

| Current Level | XP needed | Cumulative XP from 0 |
|---|---|---|
| 0 -> 1 | 50 | 50 |
| 1 -> 2 | 100 | 150 |
| 5 -> 6 | 300 | 1 050 |
| 10 -> 11 | 550 | 3 300 |
| 25 -> 26 | 1 300 | 16 575 |
| 50 -> 51 | 2 550 | 64 350 |
| 98 -> 99 | 4 950 | 247 500 |
| 99 | -- (max) | -- |

**Maximum level: 99**

### Treasure odds (Luck effect)

Higher fishing levels passively apply the Luck status effect while you fish, which increases treasure probability in the vanilla fishing loot table.

| Fishing Level | Luck Amplifier | Approx. Treasure Chance |
|---|---|---|
| 0 | None | ~10% (vanilla) |
| 1 - 9 | I | ~11% |
| 10 - 24 | III | ~13% |
| 25 - 49 | V | ~15%, no junk |
| 50 - 74 | VIII | ~18% |
| 75 - 99 | XII | ~21% |

The effect is refreshed every time you catch something and lasts 30 seconds.

---

## Crafting Recipes

### Fisherman's Contract

Used to hire a Fisherman. **Drop it on top of a chest** to spawn and link him to that chest.

```
[ ]  [Fishing Rod]  [ ]
[ ]  [Emerald]      [ ]
[ ]  [ ]            [ ]
```

**Result:** 1x Fisherman's Contract (Knowledge Book)

---

### Fisherman's Promotion I (Lv 1 -> 2)

Upgrades the Fisherman from Level 1 to Level 2.
**Drop within 2 blocks of the Fisherman** to apply.

```
[Emerald]  [Emerald]  [Emerald]
[Emerald]  [Cod]      [Emerald]
[Emerald]  [Emerald]  [Emerald]
```

**Result:** 1x Heart of the Sea

---

### Fisherman's Promotion II (Lv 2 -> 3)

Upgrades the Fisherman from Level 2 to Level 3 (maximum).
**Drop within 2 blocks of the Fisherman** to apply.

```
[Diamond]  [Diamond]  [Diamond]
[Diamond]  [Salmon]   [Diamond]
[Diamond]  [Diamond]  [Diamond]
```

**Result:** 1x Echo Shard

---

## Fisherman Villager

The Fisherman is a stationary, invulnerable villager that automatically deposits fish directly into a linked chest. He does **not** interact with or change vanilla fisherman villagers.

### Summoning

1. Craft a **Fisherman's Contract** (see recipe above).
2. Stand near a chest and **drop the item** (default: `Q`) so it lands on top of the chest.
3. The Fisherman spawns 2 blocks above the chest and is linked to it automatically.

### Upgrading

1. Craft the appropriate **Promotion badge** (Heart of the Sea for Lv 2, Echo Shard for Lv 3).
2. **Drop the badge** within 2 blocks of the Fisherman.
3. He consumes the badge, levels up, and announces the upgrade in chat.

### Dismissing

Drop a **Fire Charge** within 2 blocks of the Fisherman to dismiss him. He and his chest-link are removed cleanly.

### Catch rates

| Fisherman Level | Catch interval | Items deposited into chest |
|---|---|---|
| 1 | Every 60 seconds | Random basic fish (cod, salmon, tropical fish) |
| 2 | Every 40 seconds | More fish + 10% chance of a treasure item |
| 3 | Every 20 seconds | Generous fish + ~30% chance of treasure per catch |

Fish go **directly into the linked chest**. The Fisherman pauses automatically when the chest is full and resumes when space is available.

### Notes

- Multiple Fishermen can be active at once, each linked to their own chest.
- The Fisherman will not trade with you.
- He cannot be killed, pushed, or drowned.

---

## Admin Commands

Check a player's fishing stats:
```
scoreboard players get <player> fishpack.level
scoreboard players get <player> fishpack.xp
```

Set a player's fishing level manually (then re-run set_xp_needed to recalculate the threshold):
```
scoreboard players set <player> fishpack.level <0-99>
execute as <player> run function fishpack:fishing/set_xp_needed
```

List all active Fisherman villagers:
```
/tag @e[type=minecraft:villager] list
```

Remove all Fishermen and their chest links (use when fire charge dismissal is not possible):
```
/kill @e[type=minecraft:villager,tag=fishpack.fisherman]
/kill @e[type=minecraft:marker,tag=fishpack.chest_anchor]
```

Both commands are needed — killing the villager alone leaves an orphaned marker that blocks re-linking the chest.

---

## Compatibility

- Does **not** modify any vanilla fishing loot tables.
- Does **not** change vanilla fisherman villager profession or trades.
- Safe to add to an existing world.
- Compatible with other datapacks that do not override `#minecraft:load` or `#minecraft:tick`.
