# Runs AS the fisherman villager whose catch did not fit
execute if entity @s[tag=fishpack.full] run return 0
tag @s add fishpack.full
function fishpack:fisherman/set_name
playsound minecraft:entity.villager.no neutral @a[distance=..16] ~ ~ ~ 1 1
