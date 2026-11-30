# Initialise any player that joined without being set up
execute as @a[tag=!fishpack.init] run function fishpack:fishing/init_player

# Fishing catches from last tick: add XP once all rarity bonuses are in
execute as @a[tag=fishpack.caught] at @s run function fishpack:fishing/process_catch

# Fishing contest timer, and the sidebar cleanup after it
execute if score #active fishpack.cstate matches 1 run function fishpack:contest/tick
execute if score #cleanup fishpack.cstate matches 1.. run function fishpack:contest/cleanup_tick

# /trigger fishpack.records
execute as @a[scores={fishpack.records=1..}] run function fishpack:trophy/show_records
# /trigger fishpack.top
execute as @a[scores={fishpack.top=1..}] run function fishpack:top/show

# Every 10 ticks: level and XP on the action bar for players holding a fishing rod
scoreboard players add #hud fishpack.tmp 1
execute if score #hud fishpack.tmp matches 10.. if entity @e[type=minecraft:text_display,tag=fishpack.trophy_label,limit=1] run function fishpack:contest/trophy_labels
execute if score #hud fishpack.tmp matches 10.. run function fishpack:fishing/hud

# Nether lava fishing (before on_rod_use resets the reel-in counter)
execute as @e[type=minecraft:fishing_bobber,tag=!fishpack.lava_no] at @s if block ~ ~ ~ minecraft:lava run function fishpack:lava/bobber
execute as @a[tag=fishpack.lava_bite] at @s run function fishpack:lava/bite_player

# Re-apply the Luck modifier whenever a rod is cast/reeled (covers respawn, admin level edits)
execute as @a[scores={fishpack.rod_use=1..}] run function fishpack:fishing/on_rod_use

# Fisherman villager: run their automation tick
execute as @e[type=minecraft:villager,tag=fishpack.fisherman] at @s run function fishpack:fisherman/tick

# Fisherman's Contract dropped on top of a container
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{fishpack:"contract"}] at @s if block ~ ~-0.5 ~ #fishpack:containers positioned ~ ~-0.5 ~ align xyz positioned ~0.5 ~ ~0.5 run function fishpack:fisherman/link_chest
