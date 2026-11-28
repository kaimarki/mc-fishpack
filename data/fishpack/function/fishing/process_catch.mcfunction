# Runs AS a player one tick after a fishing catch
tag @s remove fishpack.caught
execute unless score @s fishpack.catch_bonus matches 1.. run scoreboard players set @s fishpack.catch_bonus 0

# Elder Rod in hand? (#elder: doubles the trophy chance in trophy/roll, +5 XP below)
function fishpack:elder_rod/check
# Prospector level on the rod (#prosp); inspect_catch measures the water where the hook was
function fishpack:prospector/check

# Find the caught item: rejects re-caught items, sets contest points (#pts) and rolls for a trophy fish
tag @s add fishpack.angler
function fishpack:fishing/find_catch
tag @s remove fishpack.angler
execute if score #genuine fishpack.tmp matches 0 run return run function fishpack:fishing/reject_catch

# Treasure is worth 3 contest points (rarity bonus 15 is only ever set by catch_rare)
execute if score @s fishpack.catch_bonus matches 15 run scoreboard players set #pts fishpack.tmp 3
execute if score #active fishpack.cstate matches 1 if score #pts fishpack.tmp matches 1.. run function fishpack:contest/add_points

# Elder Rod: +5 XP (shown with the bonus) and a puff of magic
execute if score #elder fishpack.tmp matches 1 run scoreboard players add @s fishpack.catch_bonus 5
execute if score #elder fishpack.tmp matches 1 run particle minecraft:witch ~ ~1.2 ~ 0.3 0.4 0.3 0.05 12

# XP gain = 15 + current level, plus the rarity bonus (pufferfish +5, tropical fish +10, treasure +15, trophy +20)
scoreboard players set @s fishpack.catch_xp 15
scoreboard players operation @s fishpack.catch_xp += @s fishpack.level
scoreboard players operation @s fishpack.xp += @s fishpack.catch_xp
scoreboard players operation @s fishpack.xp += @s fishpack.catch_bonus

# Feedback: "+25 XP", or "+25+10 XP" with a rarity bonus
execute if score @s fishpack.catch_bonus matches 0 run function fishpack:fishing/show_catch_message
execute unless score @s fishpack.catch_bonus matches 0 run function fishpack:fishing/show_catch_message_bonus

# Check for level-up (skip if already max). level_up refreshes Luck and the nametag.
execute unless score @s fishpack.level matches 99 run function fishpack:fishing/check_level_up

# Level 90 reward, given once (also catches up players who were already 90+)
execute if score @s fishpack.level matches 90.. unless score @s fishpack.elder_rod matches 1.. run function fishpack:elder_rod/grant

# Prospector: ore from deep ocean water (30+ blocks)
execute if score #prosp fishpack.tmp matches 1.. run function fishpack:prospector/roll

# Bonus catches from level 20 (materials, ores, ...; extra fish from 45)
execute if score @s fishpack.level matches 20.. run function fishpack:fishing/give_bonus_loot

scoreboard players set @s fishpack.catch_bonus 0
