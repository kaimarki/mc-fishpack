# Initialise any player that joined without being set up
execute as @a[tag=!fishpack.init] run function fishpack:fishing/init_player

# Fisherman villager: run their automation tick
execute as @e[type=minecraft:villager,tag=fishpack.fisherman] at @s run function fishpack:fisherman/tick

# Detect Fisherman's Contract dropped on top of a chest (y-1 block is a chest)
execute as @e[type=minecraft:item,nbt={Item:{id:"minecraft:knowledge_book"}}] at @s if block ~ ~-1 ~ minecraft:chest positioned ~ ~-1 ~ run function fishpack:fisherman/do_init_from_drop
