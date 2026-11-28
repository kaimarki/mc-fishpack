# Runs AS an old fisherman standing 2 blocks above his container: move him onto it and give him the fisherman outfit
tp @s ~ ~-1 ~
data modify entity @s VillagerData.profession set value "minecraft:fisherman"
execute store result entity @s VillagerData.level int 1 run scoreboard players get @s fishpack.fm_level
data modify entity @s Offers set value {Recipes:[]}
