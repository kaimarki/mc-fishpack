# Runs AS the freshly caught item entity: contest points by type, then the trophy roll for fish
scoreboard players set #pocean fishpack.tmp 0
execute if score #prosp fishpack.tmp matches 1.. at @s run function fishpack:prospector/water
execute if items entity @s contents minecraft:cod run scoreboard players set #pts fishpack.tmp 1
execute if items entity @s contents minecraft:salmon run scoreboard players set #pts fishpack.tmp 1
execute if items entity @s contents minecraft:pufferfish run scoreboard players set #pts fishpack.tmp 2
execute if items entity @s contents minecraft:tropical_fish run scoreboard players set #pts fishpack.tmp 3
execute if items entity @s contents #fishpack:trophy_fish run function fishpack:trophy/roll
