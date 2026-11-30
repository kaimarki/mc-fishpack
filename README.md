# FishPack — Fishing Level Datapack

A Minecraft Java Edition datapack that adds a fishing XP system and an automated Fisherman villager.

---

## Installation

1. Copy the `fishpack` folder into your world's `datapacks/` directory.
2. Run `/reload` in-game (or start the server).
3. A confirmation message appears in chat when the pack is active.
4. For the Elder Rod texture and the 3D contest trophy, copy the `resourcepack` folder into `.minecraft/resourcepacks/` (rename it, for example `FishPack Resources`) and turn it on in Options > Resource Packs. On a server, zip its contents and set it as the server resource pack in `server.properties` so players get it automatically. Without it the Elder Rod still works but shows the missing-texture model.

**Requires:** Minecraft Java 26.3+ (data pack format `121`). Loot functions use the `"type"` key introduced in 26.x, so the pack no longer loads on 1.21.x.

---

## Fishing Level System

Every fish caught gives you XP and shows a message in chat:

```
[FishPack] Fish caught! +27 XP  |  Level 12  (340/650 XP)
```

### Seeing your level

- **Nametag and Tab:** your level is shown after your name, e.g. `BakedP0tato (26)`. The colour changes as you level up:
  0 dark gray · 1–9 gray · 10–24 white · 25–49 yellow · 50–74 gold · 75–98 aqua · 99 **light purple, bold**.
- **Action bar:** while you hold a fishing rod (main hand or off hand), your level and XP progress are shown above the hotbar, e.g. `Fishing Lv 26 · 76/1350 XP`.

### XP per catch

```
XP gained = 15 + current fishing level + rarity bonus
```

| Catch | Rarity bonus |
|---|---|
| Cod, salmon, junk | +0 |
| Pufferfish | +5 |
| Tropical fish | +10 |
| Treasure (enchanted book, name tag, nautilus shell, saddle, bow, enchanted fishing rod) | +15 |
| Trophy fish (see below) | +20 |

With a bonus the chat shows both parts, e.g. `+27+10 XP`.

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

### Treasure odds (Luck)

Higher fishing levels give you a permanent **Luck attribute bonus**. It is re-applied every time you cast, so it already counts for the catch that levels you up next, and it survives death.

Each point of luck changes the vanilla fishing weights: junk −2, treasure +2, fish −1. Treasure only drops in open water.

| Fishing Level | Luck | Treasure Chance (open water) |
|---|---|---|
| 0 | 0 | ~5% (vanilla) |
| 1 - 24 | +1 | ~7% (~13% with Luck of the Sea III) |
| 25 - 49 | +2 | ~9% (~16%) |
| 50 - 74 | +3 | ~11% (~18%) |
| 75 - 99 | +4 | ~13.5% (~20%) |

Luck of the Sea adds up to +3 luck on top (the Elder Rod has it). Treasure is a book, fishing rod, bow, name tag, saddle or nautilus shell, all equally likely.

Luck also slightly improves other loot (e.g. chest loot), same as vanilla Luck.

### Bonus catches (level 20+)

From level 20 every catch has a chance to give an extra item straight into your inventory. Higher levels unlock better tiers and raise the total chance.

| Unlocked at | Items | Total bonus chance |
|---|---|---|
| 20 | Oak logs, raw copper | 20% |
| 30 | Coal, charcoal, clay | 25% |
| 40 | Lapis, redstone, glowstone, nether quartz | 30% |
| 50 | Raw iron, raw gold | 33% |
| 60 | Emeralds, amethyst | 37% |
| 70 | Golden apples, tridents | 38% |
| 80 | Diamonds, shulker shells, Heart of the Sea | 40% |
| 90 | Ancient debris, netherite scrap, wither skeleton skulls | 40% |
| 99 | All tiers, plus a 1 in 200 chance of an **Elytra** | 40% |

Lower tiers stay in the mix but get rarer as better ones unlock.

**Extra fish:** from level 45 you sometimes catch more than one fish:

| Level | Extra fish |
|---|---|
| 45–54 | 40% chance of +1 |
| 55–74 | 40% +1, 15% +2 |
| 75–98 | 50% +1, 20% +2, 8% +3 |
| 99 | always +2 (3 fish per catch) |

### Trophy fish and records

Every fish you catch yourself (cod, salmon, tropical fish, pufferfish) has a **4% chance** (adjustable, see below) to be a **trophy fish**: gold name, glint and its weight in the lore, plus **+20 XP**. Heavy fish are rarer than light ones. Trophy fish don't stack with normal fish (or with each other), which is why ordinary catches stay plain.

| Fish | Trophy weight |
|---|---|
| Cod | 1.5 – 12.0 kg |
| Salmon | 2.0 – 20.0 kg |
| Tropical Fish | 0.1 – 1.5 kg |
| Pufferfish | 0.3 – 2.5 kg |

Records are kept per fish type:

- **Personal record:** a message and a firework.
- **Server record:** announced to everyone, three fireworks and a sound for all players.

Type `/trigger fishpack.records` (no op needed) to see your records, the server records and how often you placed 1st, 2nd and 3rd in fishing contests.

Admins can change the trophy chance (in %, default 4; `0` turns trophies off, `100` makes every fish a trophy, handy for testing):

```
/scoreboard players set #trophy_chance fishpack.const 4
```

### Nether lava fishing (level 50+)

From **Fishing Level 50** you can fish in **lava in the Nether** with a **Dragon Rod** (see Crafting Recipes) or the **Elder Rod**. Cast into a lava lake: the bobber floats on the lava, flames close in when a fish comes near, and the lava pops and the bobber dips when one bites. Reel in within 1.5 seconds to land it. The fish goes straight into your inventory. Lava catches give the normal XP (15 + your level) with no rarity bonus.

Lure shortens the wait (3 seconds per level). A normal rod, a too-low level or lava outside the Nether tells you why it does not work. The Fisherman villager never catches lava fish.

| Fish | Chance | Contest points | Eating |
|---|---|---|---|
| Magma Cod | 55% | 1 | 5 food, Fire Resistance 15s |
| Blaze Salmon | 37% | 2 | 6 food, Fire Resistance 30s |
| Rocktail | 8% (16% with the Elder Rod) | 4 | 8 food, Fire Resistance 60s + Regeneration |
| Claret Crab | only with Crabber | 3 | 6 food, Fire Resistance 45s |

Lava fish can't be cooked, don't burn in lava, and can be eaten even when you are full.

**Crabber** (I–III) is a fishing rod enchantment: without it you never catch a Claret Crab; with it each lava catch has a 15/25/35% chance to be a crab. Like Prospector it is a treasure enchantment (loot chests and fishing treasure books, put on with an anvil).

### Prospector enchantment

**Prospector** (I–III) is a fishing rod enchantment that lets you dredge up raw ore, but only in an **ocean** biome where the water under the hook is at least **30 blocks deep** (kelp and seagrass count as water). In practice that means deep ocean. Elsewhere it gives no ore, and chat tells you why: outside an ocean that it only works in the ocean, in a too-shallow ocean how deep the water is.

| Level | Chance per catch | Ore |
|---|---|---|
| I | 30% | Raw copper, raw iron |
| II | 50% | + raw gold |
| III | 70% | More of each, and rarely a raw iron or raw gold block |

The ore comes in addition to the normal catch. How to get it:

- From **Fishing Level 60**, every catch has a **1% chance** of a Prospector book: level I (67%) or II (33%). **Prospector III** only comes this way while you fish with the **Elder Rod** (I 50%, II 30%, III 20%).
- It is also a rare **treasure enchantment** (like Mending): enchanted books in loot chests and vanilla fishing treasure can have it at any level, III included. It is not in the enchanting table and librarians don't sell it.
- Put the book on a rod with an anvil.

### Elder Rod (level 90 reward)

Reaching **Fishing Level 90** gives you the **Elder Rod**, once per player (players who are already 90+ get it on their next catch). It has its own look (needs the resource pack) and:

- Unbreakable, Lure III, Luck of the Sea III
- **2x trophy fish chance** while you fish with it
- **+5 XP** per catch (shown like the other bonuses: `+44+5 XP`)

It works from either hand. If it is lost, an admin can give a new one:

```
/execute as <player> run function fishpack:elder_rod/give
/execute as <player> run function fishpack:dragon_rod/give
```

### Fishing contest

An admin starts a timed contest for everyone online:

```
/function fishpack:contest/start {minutes:5}
/function fishpack:contest/stop
```

- A **bossbar** shows the time left; the **sidebar** shows the live leaderboard. There is a warning at 1 minute and a countdown for the last 10 seconds.
- Points are the same at every fishing level, so beginners can win too:

| Catch | Points |
|---|---|
| Junk | 0 |
| Cod, salmon | 1 |
| Pufferfish | 2 |
| Tropical fish, treasure | 3 |
| Trophy fish | +5 on top |

- Only fish you catch yourself count (not the Fisherman's).
- At the end the top 3 are announced; players who tie share the place. Prizes go straight into the inventory:

  | Place | Prize |
  |---|---|
  | 1st | 5 diamonds, 8 bottles o' enchanting, the Fishing Contest Trophy, **+500 fishing XP** |
  | 2nd | 5 emeralds, 2 diamonds, **+300 fishing XP** |
  | 3rd | 8 gold ingots, 3 emeralds, **+200 fishing XP** |
  | Everyone else with at least 1 point | **+100 fishing XP** |

  The prizes are loot tables in `data/fishpack/loot_table/contest/`, easy to change.
- Only players online at the end are ranked.
- After the results, the sidebar shows the round's points for 15 seconds and then the **Hall of Fame** (all-time contest wins, offline players included) for 15 seconds. Admins can show the Hall of Fame any time with `/function fishpack:contest/hall_of_fame`.
- `/trigger fishpack.top` (no op needed) shows a ranking of the players online: contest wins (ties go to more 2nd, then 3rd places) and everyone's biggest trophy fish. Commands can only see online players, so offline players are only in the Hall of Fame.
- The winner also gets a **Fishing Contest Trophy**, a 3D gold cup engraved with the contest number and their name. Put it in an item frame (it stands upright on floor frames too, with the contest number and winner shown above it) or on a shelf, or wear it on your head (right-click). It needs the resource pack to show the cup.
- Every player's 1st, 2nd and 3rd places are counted permanently (`fishpack.wins_1`, `fishpack.wins_2`, `fishpack.wins_3`) and shown in `/trigger fishpack.records`.

### Fair catches

Pulling in an item that was already lying around (for example a fish you dropped into the water) counts as a catch for the game. FishPack only gives XP, contest points and trophy rolls for **freshly caught** items, so re-catching dropped items gives nothing.

### Achievements

- **Barbaric Fishing** (challenge, Adventure tab): kill a cod, salmon, tropical fish or pufferfish while holding any sword.

---

## Crafting Recipes

### Dragon Rod

Shapeless: **Fishing Rod + Netherite Scrap + 2 Blaze Rods + 2 Magma Cream**. A red rod that fishes in Nether lava (Fishing Level 50+), doesn't burn, and lasts 4x longer than a normal rod. It also works as a normal rod in water. The rod's enchantments are not carried over.

### Fisherman's Contract

Used to hire a Fisherman. **Drop it on top of a chest, trapped chest or barrel** to spawn him standing on top of it.

```
[ ]  [Fishing Rod]  [ ]
[ ]  [Emerald]      [ ]
[ ]  [ ]            [ ]
```

**Result:** 1x Fisherman's Contract (custom item, looks like a knowledge book)

---

### Fisherman's Promotion I (Lv 1 -> 2)

Upgrades the Fisherman from Level 1 to Level 2.
**Drop within 2 blocks of the Fisherman** to apply.

```
[Emerald]  [Emerald]  [Emerald]
[Emerald]  [Cod]      [Emerald]
[Emerald]  [Emerald]  [Emerald]
```

**Result:** 1x Fisherman's Promotion I (custom item, looks like a Heart of the Sea; a real Heart of the Sea does nothing)

---

### Fisherman's Promotion II (Lv 2 -> 3)

Upgrades the Fisherman from Level 2 to Level 3 (maximum).
**Drop within 2 blocks of the Fisherman** to apply.

```
[Diamond]  [Diamond]  [Diamond]
[Diamond]  [Salmon]   [Diamond]
[Diamond]  [Diamond]  [Diamond]
```

**Result:** 1x Fisherman's Promotion II (custom item, looks like an Echo Shard)

---

## Fisherman Villager

The Fisherman is a stationary, invulnerable villager that automatically deposits fish directly into a linked chest. He does **not** interact with or change vanilla fisherman villagers.

### Summoning

1. Craft a **Fisherman's Contract** (see recipe above).
2. Stand near a chest and **drop the item** (default: `Q`) so it lands on top of the chest. Only one contract from a stack is used.
3. The Fisherman stands on top of the chest (in the fisherman outfit) and works with the container directly below him. He does not trade.

### Upgrading

1. Craft the appropriate **Promotion badge** (Promotion I for Lv 2, Promotion II for Lv 3).
2. **Drop the badge** within 2 blocks of the Fisherman.
3. He consumes one badge (dropping a stack only uses one), levels up, and announces the upgrade in chat.

### Dismissing

Drop a **Fire Charge** within 2 blocks of the Fisherman to dismiss him (uses one fire charge). His contract is returned to the nearest player.

If his container is broken, he leaves on his own and drops his contract.

### Water and biomes

The Fisherman needs **water**: at least 9 water blocks within 3 blocks of his chest, at chest level or one block below (a small pond is enough). Without water he doesn't catch anything and his name shows **NO WATER** in blue; it clears within a few seconds once there is water.

Where he fishes matters: 40% of his catches are the local specialty.

| Biome | Extra catch |
|---|---|
| Warm waters (jungle, warm/lukewarm ocean, mangrove swamp) | Tropical fish, pufferfish |
| Cold waters (frozen/cold ocean, frozen river, snowy biomes) | Salmon, cod |
| Ocean, beach | Cod, some pufferfish and salmon |
| River | Salmon, some cod |
| Anywhere else | Nothing extra |

When you hire him, chat tells you what the spot is good for, and warns you if there isn't enough water.

### Catch rates

| Fisherman Level | Catch interval | Items deposited into chest |
|---|---|---|
| 1 | Every 60 seconds | Random basic fish (cod, salmon, tropical fish) |
| 2 | Every 40 seconds | More fish |
| 3 | Every 20 seconds | Generous fish + a small (~4%) chance of treasure |

His treasure is a name tag, saddle or nautilus shell, or rarely a lightly enchanted book, bow or fishing rod (enchanting table enchantments only, so never Mending or Prospector).

Fish go **directly into the linked chest**. When every slot is taken he keeps topping up stacks that are not full yet (fish that don't fit are thrown back). When nothing fits at all, his name shows **FULL** in red; it clears as soon as there is room again.

**More storage:** put a hopper under his chest and lead it into a larger storage. The hopper keeps emptying the chest, so it never fills up.

### Notes

- Multiple Fishermen can be active at once, one per container.
- Double chests: he fills the half he is above first, then the other half (54 slots).
- The Fisherman will not trade with you.
- He cannot be killed, pushed, or drowned.

---

## Admin Commands

Check a player's fishing stats:
```
scoreboard players get <player> fishpack.level
scoreboard players get <player> fishpack.xp
```

Set a player's fishing level manually (then re-run set_xp_needed to recalculate the threshold; Luck updates on their next cast):
```
scoreboard players set <player> fishpack.level <0-99>
execute as <player> run function fishpack:fishing/set_xp_needed
```

Dismiss the nearest Fisherman (contract goes to you):
```
/function fishpack:fisherman/dismiss_nearest
```

Remove all loaded Fishermen without refunds:
```
/kill @e[type=minecraft:villager,tag=fishpack.fisherman]
```

---

## Compatibility

- Does **not** modify any vanilla fishing loot tables.
- Does **not** change vanilla fisherman villager profession or trades.
- Safe to add to an existing world.
- Compatible with other datapacks that do not override `#minecraft:load` or `#minecraft:tick`.
- Uses the player list (Tab) score slot (with a blank number) so Tab also opens in singleplayer. If another pack uses that slot, whichever loads last wins; restore FishPack with `/scoreboard objectives setdisplay list fishpack.tab`.
- Puts every player on a `fishpack.lvN` team to show their level. This replaces any team the player was on, so it conflicts with other packs or plugins that use teams.
- Bonus catches are given in addition to the vanilla catch; the vanilla fishing loot tables themselves are unchanged.
