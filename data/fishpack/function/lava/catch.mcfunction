# Runs AS + AT a player who reeled in during a lava bite
tag @s remove fishpack.lava_bite
scoreboard players reset @s fishpack.lava_w
execute unless entity @s[tag=fishpack.init] run function fishpack:fishing/init_player
function fishpack:elder_rod/check
function fishpack:lava/crab_check

# Crabs only bite on a Crabber rod (15/25/35%). Otherwise Rocktail 8% (16% with the Elder Rod), Blaze Salmon 37%, Magma Cod.
scoreboard players set #lfish fishpack.tmp 0
execute store result score #lr fishpack.tmp run random value 1..100
execute if score #crab fishpack.tmp matches 1 if score #lr fishpack.tmp matches 1..15 run scoreboard players set #lfish fishpack.tmp 4
execute if score #crab fishpack.tmp matches 2 if score #lr fishpack.tmp matches 1..25 run scoreboard players set #lfish fishpack.tmp 4
execute if score #crab fishpack.tmp matches 3 if score #lr fishpack.tmp matches 1..35 run scoreboard players set #lfish fishpack.tmp 4
execute store result score #lr fishpack.tmp run random value 1..100
execute if score #lfish fishpack.tmp matches 0 if score #elder fishpack.tmp matches 1 if score #lr fishpack.tmp matches 1..16 run scoreboard players set #lfish fishpack.tmp 3
execute if score #lfish fishpack.tmp matches 0 if score #lr fishpack.tmp matches 1..8 run scoreboard players set #lfish fishpack.tmp 3
execute if score #lfish fishpack.tmp matches 0 if score #lr fishpack.tmp matches 9..45 run scoreboard players set #lfish fishpack.tmp 2
execute if score #lfish fishpack.tmp matches 0 run scoreboard players set #lfish fishpack.tmp 1
execute if score #lfish fishpack.tmp matches 1 run function fishpack:lava/land {id:"magma_cod",name:"Magma Cod",color:"gold",pts:1}
execute if score #lfish fishpack.tmp matches 2 run function fishpack:lava/land {id:"blaze_salmon",name:"Blaze Salmon",color:"yellow",pts:2}
execute if score #lfish fishpack.tmp matches 4 run function fishpack:lava/land {id:"claret_crab",name:"Claret Crab",color:"red",pts:3}
execute if score #lfish fishpack.tmp matches 3 run function fishpack:lava/land {id:"rocktail",name:"Rocktail",color:"dark_red",pts:4}

# Elder Rod: +5 XP
execute if score #elder fishpack.tmp matches 1 run scoreboard players add @s fishpack.catch_bonus 5
execute if score #elder fishpack.tmp matches 1 run particle minecraft:witch ~ ~1.2 ~ 0.3 0.4 0.3 0.05 12

# XP gain = 15 + current level (no rarity bonus for lava fish; Elder Rod +5 as in water)
scoreboard players set @s fishpack.catch_xp 15
scoreboard players operation @s fishpack.catch_xp += @s fishpack.level
scoreboard players operation @s fishpack.xp += @s fishpack.catch_xp
scoreboard players operation @s fishpack.xp += @s fishpack.catch_bonus
execute if score @s fishpack.catch_bonus matches 0 run function fishpack:fishing/show_catch_message
execute unless score @s fishpack.catch_bonus matches 0 run function fishpack:fishing/show_catch_message_bonus
execute unless score @s fishpack.level matches 99 run function fishpack:fishing/check_level_up
execute if score @s fishpack.level matches 90.. unless score @s fishpack.elder_rod matches 1.. run function fishpack:elder_rod/grant
scoreboard players set @s fishpack.catch_bonus 0
