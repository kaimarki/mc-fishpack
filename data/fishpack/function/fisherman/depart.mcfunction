# Runs AS the fisherman villager: remove him with effects
particle minecraft:poof ~ ~1 ~ 0.4 0.5 0.4 0.05 30
playsound minecraft:entity.villager.death neutral @a[distance=..16] ~ ~ ~ 0.8 1
kill @s
