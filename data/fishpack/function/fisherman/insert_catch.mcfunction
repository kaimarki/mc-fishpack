# Runs AT a container: insert one catch for the Fisherman's level (#fm_level fishpack.tmp)
# 40% of catches are the biome's specialty fish (ocean, river, warm or cold waters)
execute store result score #broll fishpack.tmp run random value 1..100
execute if score #broll fishpack.tmp matches 1..40 if function fishpack:fisherman/biome_catch run return 1

execute if score #fm_level fishpack.tmp matches 1 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t1
execute if score #fm_level fishpack.tmp matches 2 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t2
execute if score #fm_level fishpack.tmp matches 3 run loot insert ~ ~ ~ loot fishpack:fisherman/catch_t3
return 1
