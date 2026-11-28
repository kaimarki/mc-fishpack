# Runs AS the fisherman villager
scoreboard players set @s fishpack.fm_tick 0
execute store result score #fm_level fishpack.tmp run scoreboard players get @s fishpack.fm_level

# Deposit into the container 2 blocks below; skip effects if it is full
execute positioned ~ ~-2 ~ unless function fishpack:fisherman/deposit_fish run return 0

playsound minecraft:entity.fishing_bobber.retrieve neutral @a[distance=..16] ~ ~ ~ 1 1
particle minecraft:splash ~ ~1 ~ 0.4 0.2 0.4 0.5 12
