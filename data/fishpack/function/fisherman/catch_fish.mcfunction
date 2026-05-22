# Runs AS the fisherman villager
scoreboard players set @s fishpack.fm_tick 0

# Store fisherman's link ID and level in temp scores for deposit_fish to read
execute store result score #fm_id fishpack.tmp run scoreboard players get @s fishpack.link_id
execute store result score #fm_level fishpack.tmp run scoreboard players get @s fishpack.fm_level

# Find the linked chest-anchor marker and deposit fish there
execute as @e[type=minecraft:marker,tag=fishpack.chest_anchor] if score @s fishpack.link_id = #fm_id fishpack.tmp at @s run function fishpack:fisherman/deposit_fish

playsound minecraft:entity.fishing_bobber.retrieve neutral @a[distance=..16] ~ ~ ~ 1 1
particle minecraft:splash ~ ~1 ~ 0.4 0.2 0.4 0.5 12
