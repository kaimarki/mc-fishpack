# Runs AS chest-anchor marker AT the chest block
# Pause if all 27 slots are occupied
execute store result score #chest_slots fishpack.tmp run data get block ~ ~ ~ Items
execute if score #chest_slots fishpack.tmp matches 27.. run return 0

# Insert fish into the chest based on fisherman level
execute if score #fm_level fishpack.tmp matches 1 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t1
execute if score #fm_level fishpack.tmp matches 2 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t2
execute if score #fm_level fishpack.tmp matches 3 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t3
