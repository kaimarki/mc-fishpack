# Runs AS the player — grants extra fish items based on level
# Uses a single roll; stacked conditions on the same roll produce escalating odds
execute store result score #fish_roll fishpack.tmp run random value 1..100

# Level 45-54: sometimes 2 fish (40% chance +1)
execute if score @s fishpack.level matches 45..54 if score #fish_roll fishpack.tmp matches 1..40 run loot give @s loot fishpack:fishing/bonus_fish

# Level 55-74: sometimes 3 fish (40% +1, 15% +2 via same roll)
execute if score @s fishpack.level matches 55..74 if score #fish_roll fishpack.tmp matches 1..40 run loot give @s loot fishpack:fishing/bonus_fish
execute if score @s fishpack.level matches 55..74 if score #fish_roll fishpack.tmp matches 1..15 run loot give @s loot fishpack:fishing/bonus_fish

# Level 75-98: sometimes 4 fish (50% +1, 20% +2, 8% +3 via same roll)
execute if score @s fishpack.level matches 75..98 if score #fish_roll fishpack.tmp matches 1..50 run loot give @s loot fishpack:fishing/bonus_fish
execute if score @s fishpack.level matches 75..98 if score #fish_roll fishpack.tmp matches 1..20 run loot give @s loot fishpack:fishing/bonus_fish
execute if score @s fishpack.level matches 75..98 if score #fish_roll fishpack.tmp matches 1..8 run loot give @s loot fishpack:fishing/bonus_fish

# Level 99: always 3 fish (always +2)
execute if score @s fishpack.level matches 99 run loot give @s loot fishpack:fishing/bonus_fish
execute if score @s fishpack.level matches 99 run loot give @s loot fishpack:fishing/bonus_fish
