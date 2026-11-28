# Runs AS a Fisherman who has no water nearby: he does not catch anything
execute if entity @s[tag=fishpack.no_water] run return 0
tag @s add fishpack.no_water
function fishpack:fisherman/set_name
playsound minecraft:entity.villager.no neutral @a[distance=..16] ~ ~ ~ 1 1
