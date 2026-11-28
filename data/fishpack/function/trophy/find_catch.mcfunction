# Runs AS + AT a player one tick after a catch. The caught item entity was spawned at the bobber
# and has not ticked yet (Age 0; Age 1 as a fallback). Only fish can become trophies.
execute as @e[type=minecraft:item,distance=..64,nbt={Age:0s}] if items entity @s contents #fishpack:trophy_fish run tag @s add fishpack.fresh
execute as @e[type=minecraft:item,distance=..64,nbt={Age:1s}] if items entity @s contents #fishpack:trophy_fish run tag @s add fishpack.fresh
execute as @e[type=minecraft:item,tag=fishpack.fresh,sort=nearest,limit=1] run function fishpack:trophy/roll
tag @e[type=minecraft:item,tag=fishpack.fresh] remove fishpack.fresh
