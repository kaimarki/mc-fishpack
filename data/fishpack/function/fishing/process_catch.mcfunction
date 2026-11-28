# Runs AS a player one tick after a fishing catch
tag @s remove fishpack.caught
execute unless score @s fishpack.catch_bonus matches 1.. run scoreboard players set @s fishpack.catch_bonus 0

# Trophy fish: 4% of caught fish get a weight (+20 XP); personal and server records
tag @s add fishpack.angler
function fishpack:trophy/find_catch
tag @s remove fishpack.angler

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

# Bonus catches from level 20 (materials, ores, ...; extra fish from 45)
execute if score @s fishpack.level matches 20.. run function fishpack:fishing/give_bonus_loot

scoreboard players set @s fishpack.catch_bonus 0
