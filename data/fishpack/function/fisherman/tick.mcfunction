# Runs AS the fisherman villager entity, AT its position
# Older versions spawned him 2 blocks above the container without the fisherman outfit: move him down once.
execute if block ~ ~-2 ~ #fishpack:containers unless block ~ ~-1 ~ #fishpack:containers run return run function fishpack:fisherman/migrate

# No trading: wipe trades the game generates when the villager is reloaded
execute if data entity @s Offers.Recipes[0] run data modify entity @s Offers.Recipes set value []

# Container broken? Leave and refund the contract.
execute unless block ~ ~-1 ~ #fishpack:containers run return run function fishpack:fisherman/chest_lost

# Was FULL and the player made room: clear the warning right away
execute if entity @s[tag=fishpack.full] positioned ~ ~-1 ~ if function fishpack:fisherman/has_room run function fishpack:fisherman/clear_full

scoreboard players add @s fishpack.fm_tick 1
execute if entity @s[tag=fishpack.no_water] run function fishpack:fisherman/recheck_water

# Safety: if level was never initialised, default to 1
execute unless score @s fishpack.fm_level matches 1.. run scoreboard players set @s fishpack.fm_level 1

# Catch intervals: Lv1=1200t (60s), Lv2=800t (40s), Lv3=400t (20s)
execute if score @s fishpack.fm_level matches 1 if score @s fishpack.fm_tick matches 1200.. run function fishpack:fisherman/catch_fish
execute if score @s fishpack.fm_level matches 2 if score @s fishpack.fm_tick matches 800.. run function fishpack:fisherman/catch_fish
execute if score @s fishpack.fm_level matches 3 if score @s fishpack.fm_tick matches 400.. run function fishpack:fisherman/catch_fish

# Check for nearby items (upgrades or dismiss)
execute if entity @e[type=minecraft:item,distance=..2] run function fishpack:fisherman/try_upgrade
