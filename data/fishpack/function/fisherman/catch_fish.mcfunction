# Runs AS the fisherman villager
scoreboard players set @s fishpack.fm_tick 0
execute store result score #fm_level fishpack.tmp run scoreboard players get @s fishpack.fm_level

# He needs water nearby to fish
execute unless function fishpack:fisherman/has_water run return run function fishpack:fisherman/mark_no_water
execute if entity @s[tag=fishpack.no_water] run function fishpack:fisherman/clear_no_water

# Deposit into the container directly below (or the other half of a double chest); flag FULL if nothing fit
execute positioned ~ ~-1 ~ unless function fishpack:fisherman/deposit_fish run return run function fishpack:fisherman/mark_full
execute if entity @s[tag=fishpack.full] run function fishpack:fisherman/clear_full

playsound minecraft:entity.fishing_bobber.retrieve neutral @a[distance=..16] ~ ~ ~ 1 1
particle minecraft:splash ~ ~1 ~ 0.4 0.2 0.4 0.5 12
