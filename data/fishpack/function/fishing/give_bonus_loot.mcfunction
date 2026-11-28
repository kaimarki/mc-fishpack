# Runs AS the player after each manual fishing catch
# Rolls a single 1-100 number; level band determines which tier ranges are active
execute store result score #bonus_roll fishpack.tmp run random value 1..100

# Level 20-29: oak logs, raw copper (20% bonus chance)
execute if score @s fishpack.level matches 20..29 if score #bonus_roll fishpack.tmp matches 1..20 run loot give @s loot fishpack:fishing/tier_20

# Level 30-39: +coal, charcoal, clay balls; tier_20 at lower rate (25% total)
execute if score @s fishpack.level matches 30..39 if score #bonus_roll fishpack.tmp matches 1..10 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 30..39 if score #bonus_roll fishpack.tmp matches 11..25 run loot give @s loot fishpack:fishing/tier_30

# Level 40-44: +lapis, redstone, glowstone, nether quartz; coal more likely (30% total)
execute if score @s fishpack.level matches 40..44 if score #bonus_roll fishpack.tmp matches 1..5 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 40..44 if score #bonus_roll fishpack.tmp matches 6..22 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 40..44 if score #bonus_roll fishpack.tmp matches 23..30 run loot give @s loot fishpack:fishing/tier_40

# Level 45-49: same items as 40-44; multi-fish handled in bonus_fish.mcfunction (30% total)
execute if score @s fishpack.level matches 45..49 if score #bonus_roll fishpack.tmp matches 1..5 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 45..49 if score #bonus_roll fishpack.tmp matches 6..22 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 45..49 if score #bonus_roll fishpack.tmp matches 23..30 run loot give @s loot fishpack:fishing/tier_40

# Level 50-54: +raw iron, raw gold; nether quartz more likely (33% total)
execute if score @s fishpack.level matches 50..54 if score #bonus_roll fishpack.tmp matches 1..4 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 50..54 if score #bonus_roll fishpack.tmp matches 5..16 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 50..54 if score #bonus_roll fishpack.tmp matches 17..29 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 50..54 if score #bonus_roll fishpack.tmp matches 30..33 run loot give @s loot fishpack:fishing/tier_50

# Level 55-59: raw iron/gold more likely; multi-fish in bonus_fish (35% total)
execute if score @s fishpack.level matches 55..59 if score #bonus_roll fishpack.tmp matches 1..3 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 55..59 if score #bonus_roll fishpack.tmp matches 4..13 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 55..59 if score #bonus_roll fishpack.tmp matches 14..24 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 55..59 if score #bonus_roll fishpack.tmp matches 25..35 run loot give @s loot fishpack:fishing/tier_50

# Level 60-69: +emeralds, amethyst; raw iron/gold more likely (37% total)
execute if score @s fishpack.level matches 60..69 if score #bonus_roll fishpack.tmp matches 1..3 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 60..69 if score #bonus_roll fishpack.tmp matches 4..12 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 60..69 if score #bonus_roll fishpack.tmp matches 13..22 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 60..69 if score #bonus_roll fishpack.tmp matches 23..32 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 60..69 if score #bonus_roll fishpack.tmp matches 33..37 run loot give @s loot fishpack:fishing/tier_60

# Level 70-74: +trident, golden apple; emeralds more likely (38% total)
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 1..2 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 3..10 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 11..20 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 21..30 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 31..36 run loot give @s loot fishpack:fishing/tier_60
execute if score @s fishpack.level matches 70..74 if score #bonus_roll fishpack.tmp matches 37..38 run loot give @s loot fishpack:fishing/tier_70

# Level 75-79: same items as 70-74; multi-fish in bonus_fish (38% total)
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 1..2 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 3..10 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 11..20 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 21..30 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 31..36 run loot give @s loot fishpack:fishing/tier_60
execute if score @s fishpack.level matches 75..79 if score #bonus_roll fishpack.tmp matches 37..38 run loot give @s loot fishpack:fishing/tier_70

# Level 80-89: +diamonds, HotS, shulker shell; more emeralds/iron/gold (40% total)
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 1..2 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 3..9 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 10..18 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 19..29 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 30..36 run loot give @s loot fishpack:fishing/tier_60
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 37..38 run loot give @s loot fishpack:fishing/tier_70
execute if score @s fishpack.level matches 80..89 if score #bonus_roll fishpack.tmp matches 39..40 run loot give @s loot fishpack:fishing/tier_80

# Level 90-98: +ancient debris, netherite scrap, wither skull; more of everything (40% total)
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 1..2 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 3..8 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 9..17 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 18..27 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 28..34 run loot give @s loot fishpack:fishing/tier_60
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 35..36 run loot give @s loot fishpack:fishing/tier_70
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 37..38 run loot give @s loot fishpack:fishing/tier_80
execute if score @s fishpack.level matches 90..98 if score #bonus_roll fishpack.tmp matches 39..40 run loot give @s loot fishpack:fishing/tier_90

# Level 99: max — all tiers active; always +2 fish; 0.5% elytra (40% item bonus total)
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 1..2 run loot give @s loot fishpack:fishing/tier_20
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 3..7 run loot give @s loot fishpack:fishing/tier_30
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 8..16 run loot give @s loot fishpack:fishing/tier_40
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 17..26 run loot give @s loot fishpack:fishing/tier_50
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 27..33 run loot give @s loot fishpack:fishing/tier_60
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 34..35 run loot give @s loot fishpack:fishing/tier_70
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 36..38 run loot give @s loot fishpack:fishing/tier_80
execute if score @s fishpack.level matches 99 if score #bonus_roll fishpack.tmp matches 39..40 run loot give @s loot fishpack:fishing/tier_90
execute if score @s fishpack.level matches 99 store result score #elytra_roll fishpack.tmp run random value 1..200
execute if score @s fishpack.level matches 99 if score #elytra_roll fishpack.tmp matches 1 run give @s minecraft:elytra

# Level 60+: 1% chance of a Prospector book (I/II; III only with the Elder Rod)
execute if score @s fishpack.level matches 60.. store result score #book_roll fishpack.tmp run random value 1..100
execute if score @s fishpack.level matches 60.. if score #book_roll fishpack.tmp matches 1..1 run function fishpack:prospector/book

# Multi-fish bonus applies from level 45+
execute if score @s fishpack.level matches 45.. run function fishpack:fishing/bonus_fish
