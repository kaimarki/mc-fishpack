# Runs AS the fisherman villager
# T2 badge: Heart of the Sea (8 emeralds + cod in crafting)
execute if score @s fishpack.fm_level matches 1 if entity @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:heart_of_the_sea"}}] run function fishpack:fisherman/upgrade_to_2

# T3 badge: Echo Shard (8 diamonds + salmon in crafting)
execute if score @s fishpack.fm_level matches 2 if entity @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:echo_shard"}}] run function fishpack:fisherman/upgrade_to_3

# Dismiss: drop a fire charge on the fisherman
execute if entity @e[type=minecraft:item,distance=..2,nbt={Item:{id:"minecraft:fire_charge"}}] run function fishpack:fisherman/dismiss
